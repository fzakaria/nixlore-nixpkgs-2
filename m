From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastnlo_toolkit: 2.3.1pre-2402 -> 2.3.1pre-2411, enable python, rename
Date: Sat, 24 Apr 2021 13:32:52 +0000
Message-ID: <120524.c826093762@nixpkgs.nixlore.dev>
In-Reply-To: <120524@nixpkgs.nixlore.dev>
References: <120524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120524#issuecomment-826093762
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120524` at 39838691 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fastnlo_toolkit

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/physics/fastnlo_toolkit/default.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidwar: fix build
Date: Thu, 03 Jun 2021 11:39:58 +0000
Message-ID: <125480.c853804320@nixpkgs.nixlore.dev>
In-Reply-To: <125480@nixpkgs.nixlore.dev>
References: <125480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125480#issuecomment-853804320
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125480` at 9afb66ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- liquidwar

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/games/liquidwar/default.nix:18:3:
```
   |
18 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 125480` at 9afb66ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- liquidwar

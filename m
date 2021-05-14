From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.5.1 -> 5.5.2
Date: Fri, 14 May 2021 21:15:26 +0000
Message-ID: <123036.c841507758@nixpkgs.nixlore.dev>
In-Reply-To: <123036@nixpkgs.nixlore.dev>
References: <123036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123036#issuecomment-841507758
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123036` at f92ef036 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- homebank

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/office/homebank/default.nix:12:3:
```
   |
12 |   buildInputs = [ gtk libofx intltool libsoup
   |   ^
```
--------

Result of `nixpkgs-review pr 123036` at f92ef036 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- homebank

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatrace: 0.16.2 -> 0.16.3
Date: Sun, 16 May 2021 03:38:54 +0000
Message-ID: <123191.c841760929@nixpkgs.nixlore.dev>
In-Reply-To: <123191@nixpkgs.nixlore.dev>
References: <123191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123191#issuecomment-841760929
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123191` at ff04cdd6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fatrace

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/fatrace/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/fatrace/default.nix:18:3:
```
   |
18 |   buildInputs = [ python3 which ];
   |   ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipv6calc: 2.2.0 -> 3.2.0
Date: Mon, 30 Aug 2021 16:23:45 +0000
Message-ID: <136168.c908484673@nixpkgs.nixlore.dev>
In-Reply-To: <136168@nixpkgs.nixlore.dev>
References: <136168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136168#issuecomment-908484673
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136168` at ed7e5ab3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ip2location-c
- ipv6calc

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ip2location-c/default.nix:38:5:
```
   |
38 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 136168` at ed7e5ab3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ip2location-c
- ipv6calc

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/ipv6calc/default.nix:68:5:
```
   |
68 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/ipv6calc/default.nix:23:3:
```
   |
23 |   buildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ip2location-c/default.nix:38:5:
```
   |
38 |     maintainers = with maintainers; [ ];
   |     ^
```

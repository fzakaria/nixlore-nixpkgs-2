From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 1.05.2 -> 1.05.3
Date: Wed, 18 Aug 2021 06:07:06 +0000
Message-ID: <134490.c900837455@nixpkgs.nixlore.dev>
In-Reply-To: <134490@nixpkgs.nixlore.dev>
References: <134490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134490#issuecomment-900837455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134490` at 90f7da71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vkquake

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/quakespasm/vulkan.nix:57:5:
```
   |
57 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/games/quakespasm/vulkan.nix:44:3:
```
   |
44 |   meta = with lib; {
   |   ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/games/quakespasm/vulkan.nix:35:3:
```
   |
35 |   makeFlags = [ "prefix=$(out) bindir=$(out)/bin" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 134490` at 90f7da71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vkquake

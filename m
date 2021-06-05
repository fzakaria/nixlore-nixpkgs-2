From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python3Packages.subliminal: readd again
Date: Sat, 05 Jun 2021 21:48:31 +0000
Message-ID: <125849.c855300129@nixpkgs.nixlore.dev>
In-Reply-To: <125849@nixpkgs.nixlore.dev>
References: <125849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125849#issuecomment-855300129
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125849` at f604d15d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.subliminal
- python39Packages.subliminal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/subliminal/default.nix:50:3:
```
   |
50 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 125849` at f604d15d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.subliminal
- python39Packages.subliminal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/subliminal/default.nix:50:3:
```
   |
50 |   meta = with lib; {
   |   ^
```

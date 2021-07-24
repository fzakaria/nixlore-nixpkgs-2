From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] man-pages: 5.11 -> 5.12
Date: Sat, 24 Jul 2021 03:53:00 +0000
Message-ID: <131211.c885994944@nixpkgs.nixlore.dev>
In-Reply-To: <131211@nixpkgs.nixlore.dev>
References: <131211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131211#issuecomment-885994944
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131211` at e7c07d8e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- man-pages

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/documentation/man-pages/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 131211` at e7c07d8e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- man-pages

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/documentation/man-pages/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```

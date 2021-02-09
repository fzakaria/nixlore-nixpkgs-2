From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imbalanced-learn: fix tests
Date: Tue, 09 Feb 2021 15:12:17 +0000
Message-ID: <112526.c776011838@nixpkgs.nixlore.dev>
In-Reply-To: <112526@nixpkgs.nixlore.dev>
References: <112526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112526#issuecomment-776011838
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112526` at 38b417b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.imbalanced-learn <https://gist.github.com/5821234bb8b3fbe88cfe8401a4cf67e8>
- python38Packages.imbalanced-learn <https://gist.github.com/19809a7a6deb5cf68b152845f853b449>
- python39Packages.imbalanced-learn <https://gist.github.com/ed23ec6fa89ace4f5a5aee3c2b64acd6>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/imbalanced-learn/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```

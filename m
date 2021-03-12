From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django_contrib_comments: 2.0.0 -> 2.1.0
Date: Fri, 12 Mar 2021 17:22:05 +0000
Message-ID: <116077.c797636853@nixpkgs.nixlore.dev>
In-Reply-To: <116077@nixpkgs.nixlore.dev>
References: <116077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116077#issuecomment-797636853
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116077` at 3d91abbb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_contrib_comments <https://gist.github.com/ab7976db5baf928f95c15e5f1a563ad8>
- python39Packages.django_contrib_comments <https://gist.github.com/ae8c90c8c9c1d9aa76aea65fbd14c17a>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_contrib_comments/default.nix:18:3:
```
   |
18 |   meta = with lib; {
   |   ^
```

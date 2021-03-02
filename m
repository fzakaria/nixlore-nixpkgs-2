From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.django-q: 1.3.4 -> 1.3.5
Date: Tue, 02 Mar 2021 06:29:30 +0000
Message-ID: <114808.c788651961@nixpkgs.nixlore.dev>
In-Reply-To: <114808@nixpkgs.nixlore.dev>
References: <114808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114808#issuecomment-788651961
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114808` at f6dda07f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- mailman-web <https://gist.github.com/91c2468c17481455ab9ec2d9b09f3821> (python38Packages.mailman-web)
- python37Packages.django-q <https://gist.github.com/6caf4f55f87d0f58c14901d04431a856>
- python37Packages.hyperkitty <https://gist.github.com/b61cc334ba638f1c8e23fc5fee6cce62>
- python37Packages.mailman-web <https://gist.github.com/d7144a4f46817cf5f79373f0017e1aed>
- python38Packages.django-q <https://gist.github.com/85a5523e4644f933681513535816c07e>
- python38Packages.hyperkitty <https://gist.github.com/70acbc9a3945022c0703bbc32eb6b581>
- python39Packages.django-q <https://gist.github.com/c5c8cbab57ec55e803fd4480fb578fb8>
- python39Packages.hyperkitty <https://gist.github.com/9e855a922d21cf1f889fe789e811df17>
- python39Packages.mailman-web <https://gist.github.com/a91bac2125d566bd85a2259f6a96cf36>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-q/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```

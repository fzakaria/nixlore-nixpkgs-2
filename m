From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.ckcc-protocol: 1.0.2 -> 1.0.3
Date: Thu, 25 Feb 2021 03:49:22 +0000
Message-ID: <114310.c785556241@nixpkgs.nixlore.dev>
In-Reply-To: <114310@nixpkgs.nixlore.dev>
References: <114310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114310#issuecomment-785556241
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114310` at e46f8095 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.ckcc-protocol <https://gist.github.com/bb56397c55c6011def66518961d418ed>
- python38Packages.ckcc-protocol <https://gist.github.com/8fbf78ea7ceff1c3d6e7dee7b10baf82>
- python39Packages.ckcc-protocol <https://gist.github.com/123a9f791883544159707dfe546f3974>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ckcc-protocol/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```

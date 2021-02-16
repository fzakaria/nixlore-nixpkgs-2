From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bindfs: 1.14.9 -> 1.15.0
Date: Tue, 16 Feb 2021 14:24:54 +0000
Message-ID: <113308.c779869472@nixpkgs.nixlore.dev>
In-Reply-To: <113308@nixpkgs.nixlore.dev>
References: <113308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113308#issuecomment-779869472
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113308` at 6abcada9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bindfs <https://gist.github.com/45884a8354ddaf2cceaf5ecf40c17c36>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/bindfs/default.nix:21:5:
```
   |
21 |     license     = lib.licenses.gpl2;
   |     ^
```

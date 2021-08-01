From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] epson-escpr2: 1.1.34 -> 1.1.38
Date: Sun, 01 Aug 2021 22:46:36 +0000
Message-ID: <132336.c890598991@nixpkgs.nixlore.dev>
In-Reply-To: <132336@nixpkgs.nixlore.dev>
References: <132336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132336#issuecomment-890598991
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132336` at 260df793 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epson-escpr2

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/drivers/epson-escpr2/default.nix:30:15:
```
   |
30 |   patches = [ ./cups-filter-ppd-dirs.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/drivers/epson-escpr2/default.nix:44:5:
```
   |
44 |     license = licenses.gpl2;
   |     ^
```

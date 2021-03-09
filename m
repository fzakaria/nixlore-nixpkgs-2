From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 03.03.01 -> 03.03.05
Date: Tue, 09 Mar 2021 17:52:19 +0000
Message-ID: <115542.c794229674@nixpkgs.nixlore.dev>
In-Reply-To: <115542@nixpkgs.nixlore.dev>
References: <115542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115542#issuecomment-794229674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115542` at 0957c818 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- wyrd

  1 package built:

- remind <https://gist.github.com/29ca8599304ee2984019a3ac2fd72e2d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/remind/default.nix:45:5:
```
   |
45 |     license = lib.licenses.gpl2;
   |     ^
```

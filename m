From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xl2tpd: 1.3.15 -> 1.3.16
Date: Tue, 09 Feb 2021 19:45:27 +0000
Message-ID: <112560.c776195306@nixpkgs.nixlore.dev>
In-Reply-To: <112560@nixpkgs.nixlore.dev>
References: <112560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112560#issuecomment-776195306
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112560` at 14232284 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- networkmanager-l2tp <https://gist.github.com/241d6375a0e4c7380dab04a87380a43d> (gnome3.networkmanager-l2tp)
- xl2tpd <https://gist.github.com/a060719ff9cc25502e58d55010d655c5>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/xl2tpd/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```

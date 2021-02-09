From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yad: 7.2 -> 7.3
Date: Tue, 09 Feb 2021 19:46:02 +0000
Message-ID: <112564.c776195631@nixpkgs.nixlore.dev>
In-Reply-To: <112564@nixpkgs.nixlore.dev>
References: <112564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112564#issuecomment-776195631
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112564` at 18a0bb14 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yad <https://gist.github.com/95a8031ff51a6e416f1d1d6c953e9224>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/yad/default.nix:46:5:
```
   |
46 |     license = licenses.gpl3;
   |     ^
```

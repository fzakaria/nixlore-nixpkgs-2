From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlockmore: 5.65 -> 5.66
Date: Wed, 10 Mar 2021 03:55:12 +0000
Message-ID: <115684.c794830710@nixpkgs.nixlore.dev>
In-Reply-To: <115684@nixpkgs.nixlore.dev>
References: <115684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115684#issuecomment-794830710
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115684` at fdba234c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xlockmore <https://gist.github.com/26d1a370005b83ef453c4755e05c5e34>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/screensavers/xlockmore/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```

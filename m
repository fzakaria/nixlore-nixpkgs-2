From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.20.0 -> 1.21.0
Date: Sun, 21 Feb 2021 03:10:28 +0000
Message-ID: <113862.c782787900@nixpkgs.nixlore.dev>
In-Reply-To: <113862@nixpkgs.nixlore.dev>
References: <113862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113862#issuecomment-782787900
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113862` at 04a77e93 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- powerline-go <https://gist.github.com/7209219a196dd9ac60e6d48f841b7661>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/powerline-go/default.nix:20:5:
```
   |
20 |     license = licenses.gpl3;
   |     ^
```

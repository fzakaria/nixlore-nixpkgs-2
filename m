From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] progress: 0.15 -> 0.16
Date: Fri, 12 Mar 2021 14:36:30 +0000
Message-ID: <116052.c797528952@nixpkgs.nixlore.dev>
In-Reply-To: <116052@nixpkgs.nixlore.dev>
References: <116052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116052#issuecomment-797528952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116052` at 24139428 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- progress <https://gist.github.com/fcf3a69bb58f719d138eea19afd4bb7d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/progress/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```

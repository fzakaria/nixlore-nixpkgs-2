From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: 1.1.0 -> 1.2.2
Date: Tue, 17 Aug 2021 04:15:05 +0000
Message-ID: <134197.c899980217@nixpkgs.nixlore.dev>
In-Reply-To: <134197@nixpkgs.nixlore.dev>
References: <134197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134197#issuecomment-899980217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134197` at b9792319 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nvtop

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/nvtop/default.nix:30:5:
```
   |
30 |     license = licenses.gpl3;
   |     ^
```

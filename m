From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: 0.2.68 -> 0.2.71
Date: Fri, 23 Apr 2021 10:47:13 +0000
Message-ID: <120320.c825573019@nixpkgs.nixlore.dev>
In-Reply-To: <120320@nixpkgs.nixlore.dev>
References: <120320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120320#issuecomment-825573019
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120320` at c5f380a0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ffsend

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ffsend/default.nix:57:5:
```
   |
57 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120320` at 56e17330 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ffsend

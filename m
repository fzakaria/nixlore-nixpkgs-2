From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 03.03.05 -> 03.03.06
Date: Tue, 13 Apr 2021 08:32:30 +0000
Message-ID: <119297.c818554491@nixpkgs.nixlore.dev>
In-Reply-To: <119297@nixpkgs.nixlore.dev>
References: <119297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119297#issuecomment-818554491
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119297` at 034a957b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- remind
- wyrd

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/remind/default.nix:51:5:
```
   |
51 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 119297` at 14b80482 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- wyrd

  1 package built successfully:

- remind

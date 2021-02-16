From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btfs: 2.23 -> 2.24
Date: Tue, 16 Feb 2021 22:02:21 +0000
Message-ID: <113342.c780146046@nixpkgs.nixlore.dev>
In-Reply-To: <113342@nixpkgs.nixlore.dev>
References: <113342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113342#issuecomment-780146046
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113342` at b7d9b769 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- btfs <https://gist.github.com/c256079e695f092ed0d90fd3531d334c>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/btfs/default.nix:23:5:
```
   |
23 |     license     = licenses.gpl3;
   |     ^
```

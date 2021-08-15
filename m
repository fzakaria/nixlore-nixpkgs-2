From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: 2.3.1 -> 2.3.2
Date: Sun, 15 Aug 2021 12:05:42 +0000
Message-ID: <133981.c899040494@nixpkgs.nixlore.dev>
In-Reply-To: <133981@nixpkgs.nixlore.dev>
References: <133981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133981#issuecomment-899040494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133981` at bd514f19 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xosview2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/xosview2/default.nix:37:5:
```
   |
37 |     license = with licenses; [ gpl2 bsdOriginal ];
   |     ^
```

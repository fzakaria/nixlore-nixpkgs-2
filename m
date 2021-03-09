From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smbnetfs: 0.6.2 -> 0.6.3
Date: Tue, 09 Mar 2021 18:05:56 +0000
Message-ID: <115566.c794246248@nixpkgs.nixlore.dev>
In-Reply-To: <115566@nixpkgs.nixlore.dev>
References: <115566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115566#issuecomment-794246248
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115566` at a008b149 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- smbnetfs <https://gist.github.com/d770054d7edee95c641d6b6504fdd8e7>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/smbnetfs/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```

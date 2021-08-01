From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 16.0 -> 17.0
Date: Sun, 01 Aug 2021 05:20:30 +0000
Message-ID: <132280.c890453162@nixpkgs.nixlore.dev>
In-Reply-To: <132280@nixpkgs.nixlore.dev>
References: <132280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132280#issuecomment-890453162
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132280` at 01214c8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openmsx

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/openmsx/default.nix:73:5:
```
   |
73 |     license = with licenses; [ bsd2 boost gpl2 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 132280` at 35a3cbc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openmsx

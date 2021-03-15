From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.3.2 -> 0.3.3
Date: Mon, 15 Mar 2021 11:19:20 +0000
Message-ID: <116402.c799338983@nixpkgs.nixlore.dev>
In-Reply-To: <116402@nixpkgs.nixlore.dev>
References: <116402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116402#issuecomment-799338983
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116402` at 226be786 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openrct2 <https://gist.github.com/20f2cd3b3a7b50e7f760a707268bffd8>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/openrct2/default.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 116402` at 226be786 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openrct2 <https://gist.github.com/3d6fd9c1530d52f7596b4b247c9ae520>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/openrct2/default.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```

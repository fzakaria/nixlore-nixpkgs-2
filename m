From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcm2ps: 8.14.11 -> 8.14.12
Date: Tue, 20 Jul 2021 10:03:21 +0000
Message-ID: <130736.c883267155@nixpkgs.nixlore.dev>
In-Reply-To: <130736@nixpkgs.nixlore.dev>
References: <130736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130736#issuecomment-883267155
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130736` at 9d69d3e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- abcm2ps

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/audio/abcm2ps/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130736` at 9d69d3e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- abcm2ps

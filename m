From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxkb: init at 0.9.0
Date: Sun, 07 Mar 2021 12:02:45 +0000
Message-ID: <115323.c792266433@nixpkgs.nixlore.dev>
In-Reply-To: <115323@nixpkgs.nixlore.dev>
References: <115323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115323#issuecomment-792266433
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115323` at 1e08c477 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gxkb <https://gist.github.com/ead1009892156d7b8cbff00b7550be82>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/gxkb/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 115323` at 1e08c477 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gxkb <https://gist.github.com/b1a65d798bd667e67abd62223172756f>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/gxkb/default.nix:25:5:
```
   |
25 |     license = licenses.gpl2;
   |     ^
```

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffglue: 0.11.1 -> 0.12.0
Date: Wed, 24 Mar 2021 21:40:10 +0000
Message-ID: <117521.c806203702@nixpkgs.nixlore.dev>
In-Reply-To: <117521@nixpkgs.nixlore.dev>
References: <117521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117521#issuecomment-806203702
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117521` at 082d8316 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sniffglue

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/sniffglue/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 117521` at 082d8316 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sniffglue

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/sniffglue/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```

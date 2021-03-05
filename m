From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkadot: 0.8.28-1 -> 0.8.29
Date: Fri, 05 Mar 2021 15:09:17 +0000
Message-ID: <115190.c791478952@nixpkgs.nixlore.dev>
In-Reply-To: <115190@nixpkgs.nixlore.dev>
References: <115190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115190#issuecomment-791478952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115190` at 0e33ee4c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- polkadot <https://gist.github.com/ce54dc8ef561097988f4249914acef0a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/polkadot/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 115190` at 0e33ee4c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- polkadot <https://gist.github.com/291675773a5b39b853f1f3a4050a3247>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/polkadot/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```

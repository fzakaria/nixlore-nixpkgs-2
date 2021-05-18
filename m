From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.2.4 -> 2.2.5
Date: Tue, 18 May 2021 12:31:17 +0000
Message-ID: <123510.c843130921@nixpkgs.nixlore.dev>
In-Reply-To: <123510@nixpkgs.nixlore.dev>
References: <123510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123510#issuecomment-843130921
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123510` at d1b9860b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gensio
- ser2net

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 123510` at d1b9860b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gensio
- ser2net
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```

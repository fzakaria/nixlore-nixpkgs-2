From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.m17n: 1.4.4 -> 1.4.5
Date: Wed, 28 Apr 2021 18:28:44 +0000
Message-ID: <121056.c828681905@nixpkgs.nixlore.dev>
In-Reply-To: <121056@nixpkgs.nixlore.dev>
References: <121056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121056#issuecomment-828681905
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121056` at d8a8596b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ibus-engines.m17n

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix:51:5:
```
   |
51 |     license = licenses.gpl2;
   |     ^
```

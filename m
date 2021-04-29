From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcov: 36 -> 38
Date: Thu, 29 Apr 2021 15:19:11 +0000
Message-ID: <121160.c829328795@nixpkgs.nixlore.dev>
In-Reply-To: <121160@nixpkgs.nixlore.dev>
References: <121160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121160#issuecomment-829328795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121160` at ac955a3a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kcov

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/kcov/default.nix:33:5:
```
   |
33 |     license = licenses.gpl2;
   |     ^
```

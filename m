From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skanlite: name -> pname, update homepage & license
Date: Sun, 28 Feb 2021 10:26:01 +0000
Message-ID: <114633.c787429639@nixpkgs.nixlore.dev>
In-Reply-To: <114633@nixpkgs.nixlore.dev>
References: <114633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114633#issuecomment-787429639
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114633` at df7f8c0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- skanlite <https://gist.github.com/b60e6b0698ef300ecc15a333451bf843>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/skanlite/default.nix:26:5:
```
   |
26 |     license     = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 114633` at df7f8c0a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- skanlite <https://gist.github.com/3a7afdca897c80e684f7872d107db3fe>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/skanlite/default.nix:26:5:
```
   |
26 |     license     = licenses.gpl2;
   |     ^
```

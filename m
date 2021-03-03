From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: 2.52 -> 2.53
Date: Wed, 03 Mar 2021 09:50:30 +0000
Message-ID: <114965.c789585661@nixpkgs.nixlore.dev>
In-Reply-To: <114965@nixpkgs.nixlore.dev>
References: <114965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114965#issuecomment-789585661
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114965` at dc556a3d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- frotz <https://gist.github.com/924230b1a467c7ecc99df9e30f724d59>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/frotz/default.nix:38:5:
```
   |
38 |     license = licenses.gpl2;
   |     ^
```

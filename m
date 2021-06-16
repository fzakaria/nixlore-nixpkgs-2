From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimlib: 6.3.0 -> 6.3.2
Date: Wed, 16 Jun 2021 18:23:15 +0000
Message-ID: <127084.c862609332@nixpkgs.nixlore.dev>
In-Reply-To: <127084@nixpkgs.nixlore.dev>
References: <127084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127084#issuecomment-862609332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127084` at 23731ae2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- kiwix

  1 package built successfully:

- zimlib

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/zimlib/default.nix:51:5:
```
   |
51 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 127084` at 23731ae2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kiwix
- zimlib

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/zimlib/default.nix:51:5:
```
   |
51 |     license = licenses.gpl2;
   |     ^
```

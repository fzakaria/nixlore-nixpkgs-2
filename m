From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslu: init at 3.2.3
Date: Wed, 19 May 2021 18:50:51 +0000
Message-ID: <123710.c844377242@nixpkgs.nixlore.dev>
In-Reply-To: <123710@nixpkgs.nixlore.dev>
References: <123710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123710#issuecomment-844377242
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123710` at c0e9fbd3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wslu

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/wslu/default.nix:19:5:
```
   |
19 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 123710` at c0e9fbd3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- wslu

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/wslu/default.nix:19:5:
```
   |
19 |     license = licenses.gpl3;
   |     ^
```

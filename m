From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libthreadar: 1.3.1 -> 1.3.2
Date: Fri, 30 Apr 2021 21:05:08 +0000
Message-ID: <121317.c830391689@nixpkgs.nixlore.dev>
In-Reply-To: <121317@nixpkgs.nixlore.dev>
References: <121317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121317#issuecomment-830391689
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121317` at 4ebe7763 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dar
- libthreadar

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libthreadar/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 121317` at 4ebe7763 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dar
- libthreadar

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libthreadar/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl3;
   |     ^
```

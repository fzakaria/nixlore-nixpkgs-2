From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensm: 3.3.23 -> 3.3.24
Date: Mon, 16 Aug 2021 21:42:08 +0000
Message-ID: <134236.c899837146@nixpkgs.nixlore.dev>
In-Reply-To: <134236@nixpkgs.nixlore.dev>
References: <134236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134236#issuecomment-899837146
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134236` at 1bbb28da run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mvapich
- opensm

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/opensm/default.nix:28:5:
```
   |
28 |     license = licenses.gpl2; # dual licensed as 2-clause BSD
   |     ^
```

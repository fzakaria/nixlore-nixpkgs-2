From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.12.3 -> 1.12.4
Date: Wed, 17 Feb 2021 00:34:42 +0000
Message-ID: <113348.c780209153@nixpkgs.nixlore.dev>
In-Reply-To: <113348@nixpkgs.nixlore.dev>
References: <113348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113348#issuecomment-780209153
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113348` at bb3e5d82 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ibus-engines.table <https://gist.github.com/53dc26db52da7c4b3645fc7bf1e27a22>
- ibus-engines.table-chinese <https://gist.github.com/67e462a6f041c317f2bfdfd4295cee78>
- ibus-engines.table-others <https://gist.github.com/c03ca7be871e224543c89257ed46caff>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix:63:5:
```
   |
63 |     license      = licenses.lgpl21;
   |     ^
```

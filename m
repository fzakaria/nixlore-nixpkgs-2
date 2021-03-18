From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.12.4 -> 1.12.5
Date: Thu, 18 Mar 2021 12:18:52 +0000
Message-ID: <116721.c801880777@nixpkgs.nixlore.dev>
In-Reply-To: <116721@nixpkgs.nixlore.dev>
References: <116721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116721#issuecomment-801880777
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116721` at 3d41b71d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ibus-engines.table <https://gist.github.com/e993c05aaefaab9a1d9120db265185d2>
- ibus-engines.table-chinese <https://gist.github.com/70afcd20b462e3095704cd89e0b2184f>
- ibus-engines.table-others <https://gist.github.com/a953e0e3e7e1fd730e72566c7b4344b1>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix:63:5:
```
   |
63 |     license      = licenses.lgpl21;
   |     ^
```

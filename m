From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxsqlite3: 4.6.2 -> 4.6.4
Date: Tue, 09 Feb 2021 19:50:21 +0000
Message-ID: <112559.c776198004@nixpkgs.nixlore.dev>
In-Reply-To: <112559@nixpkgs.nixlore.dev>
References: <112559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112559#issuecomment-776198004
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112559` at ae5e8eb9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lenmus <https://gist.github.com/cc81dd7f80113d596b189c1da6580bf3>

  2 packages built:

- wxsqlite3 <https://gist.github.com/857045609f9d82a72a69ac292208eec4>
- wxsqliteplus <https://gist.github.com/c04d19864fea00c1f8be3ea62980a539>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/wxsqlite3/default.nix:30:5:
```
   |
30 |     license = [ licenses.lgpl2 ];
   |     ^
```

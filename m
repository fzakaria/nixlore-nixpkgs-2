From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: 4.1.0 -> 4.2.0
Date: Sat, 21 Aug 2021 16:47:36 +0000
Message-ID: <134848.c903143399@nixpkgs.nixlore.dev>
In-Reply-To: <134848@nixpkgs.nixlore.dev>
References: <134848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134848#issuecomment-903143399
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134848` at 7f8422b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- squirrel-sql

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/database/squirrel-sql/default.nix:73:5:
```
   |
73 |     license = licenses.lgpl21;
   |     ^
```

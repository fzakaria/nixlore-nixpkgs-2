From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Sat, 04 Dec 2021 18:45:24 +0000
Message-ID: <146685.c986074720@nixpkgs.nixlore.dev>
In-Reply-To: <146685@nixpkgs.nixlore.dev>
References: <146685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146685#issuecomment-986074720
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New failures found by first hydra run (still ongoing, to be extended):
- postgresqlPackages.pg_auto_failover: https://github.com/NixOS/nixpkgs/pull/148621
- rogue: will drop `-DNCURSES_INTERNALS=1` workaround along with ncurses bump
- wyrd: will drop `-DNCURSES_INTERNALS=1` workaround along with ncurses bump
- squishyball: will drop `-DNCURSES_INTERNALS=1` workaround along with ncurses bump
- haskellPackages.ncurses: https://github.com/NixOS/nixpkgs/pull/148629
- liboping: https://github.com/NixOS/nixpkgs/pull/148623
- linuxPackages.sysdig: https://github.com/NixOS/nixpkgs/pull/148626
- tcptrack: https://github.com/NixOS/nixpkgs/pull/148726
- pamix: https://github.com/NixOS/nixpkgs/pull/148945
- tlf: https://github.com/NixOS/nixpkgs/pull/148964

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 26 Feb 2023 11:38:49 +0000
Message-ID: <218331.c1445338449@nixpkgs.nixlore.dev>
In-Reply-To: <218331@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#issuecomment-1445338449
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahem, I made it slower by ~1% because I forgot to remove useless code in `combine.nix`. I have force pushed the complete PR now. I get ~8% better time with nix-instantiate and this time OfBorg should agree, hopefully.

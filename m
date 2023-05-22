From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest Steam Beta fails to load steamui.so
Date: Mon, 22 May 2023 06:34:08 +0000
Message-ID: <232971.c1556620055@nixpkgs.nixlore.dev>
In-Reply-To: <232971@nixpkgs.nixlore.dev>
References: <232971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232971#issuecomment-1556620055
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with `nix-build -I nixpkgs=<local git checkout> -A steam` running with `./result/bin/steam` and using `git bisect` the bad commit is e578231cb88890520d241f15df9f825d9bb958ab part of #232284

cc @K900

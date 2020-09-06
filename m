From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move KnightOS packages into pkgs/tools/knightos
Date: Sun, 06 Sep 2020 06:40:51 +0000
Message-ID: <97013.c687710751@nixpkgs.nixlore.dev>
In-Reply-To: <97013@nixpkgs.nixlore.dev>
References: <97013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97013#issuecomment-687710751
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a change to prefix the keys with `knightos-` as discussed in that issue. Did that now, to avoid that we have the unprefixed names in 20.09, which would then mean breaking the names in 21.03 and we'd have to add aliases, etc.

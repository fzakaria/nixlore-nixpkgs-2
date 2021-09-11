From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tezos-lmdb: remove at 7.4
Date: Sat, 11 Sep 2021 13:10:07 +0000
Message-ID: <137217.c917405249@nixpkgs.nixlore.dev>
In-Reply-To: <137217@nixpkgs.nixlore.dev>
References: <137217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137217#issuecomment-917405249
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `tezos-storage` still depends on this (I didn't know), but it also depends on i`rmin < 2.7.0` so I'm not sure how to handle it. We can remove the module and re-introduce it if I need it.

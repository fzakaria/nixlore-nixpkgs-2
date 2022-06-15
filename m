From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 20:23:57 +0000
Message-ID: <177693.c1156895347@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156895347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also while we're wishing for things, I wish `meta.priority` were a partial ordering rather than a total [non-dense](https://en.wikipedia.org/wiki/Dense_order)-ordering.

So for any given package you can add a list of other packages it is strictly-less-than (or strictly-greater than).  No integers to remember and no running out of priority levels between e.g. "5" and "6".

I can never seem to remember integer priority systems like [the one in nftables](https://wiki.nftables.org/wiki-nftables/index.php/Netfilter_hooks#Priority_within_hook).

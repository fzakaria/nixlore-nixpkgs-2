From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra: 5-0-745-0 -> 5-0-783-0, geogebra6: 6-0-745-0 -> 6-0-783-0
Date: Tue, 27 Jun 2023 18:08:29 +0000
Message-ID: <238994.r1501576230@nixpkgs.nixlore.dev>
In-Reply-To: <238994@nixpkgs.nixlore.dev>
References: <238994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238994#pullrequestreview-1501576230
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While not tested extensively, i can confirm that both packages work under `x86_64-linux`. Also the change to latest electron for `geogebra6` seems to have fixed a few warnings that showed up on previous versions.

Sadly Darwin is still left untested, but i do not see anything that should create any new issues if this would be merged at least.

Reviewed-by: soupglasses <soupglasses@users.noreply.github.com>

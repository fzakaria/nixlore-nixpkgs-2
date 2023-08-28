From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.oldest-supported-numpy: fix numpy dependency
Date: Mon, 28 Aug 2023 07:49:08 +0000
Message-ID: <251559.c1695203591@nixpkgs.nixlore.dev>
In-Reply-To: <251559@nixpkgs.nixlore.dev>
References: <251559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251559#issuecomment-1695203591
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that this fixes cross compilation for pyerfa (#249111) & astropy (#249112) (the PRs that brought about this one).

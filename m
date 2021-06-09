From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] texlive: add new tlpdb parser [WIP]
Date: Wed, 09 Jun 2021 18:20:35 +0000
Message-ID: <121511.c857943460@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511#issuecomment-857943460
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl many thanks for the directions. That's ok. My target for now is generating the config files properly (first `fmtutil.cnf`, then `language.*` *including lua* and font maps), and more efficiently. Then eventually run the postaction scripts for the handful of packages that need them. I believe I can do all of those with some tweaks to `tl2nix.sed`, and that should be easy to review.

Long term, a proper parser would be nice. I am concerned about `tl2nix.sed` producing valid expressions, but with wrong details, because of changes in the database invalidating the (undocumented) assumptions.

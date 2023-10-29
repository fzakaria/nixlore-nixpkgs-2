From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_15: init at 1.15.0
Date: Sun, 29 Oct 2023 15:49:21 +0000
Message-ID: <238583.c1784149613@nixpkgs.nixlore.dev>
In-Reply-To: <238583@nixpkgs.nixlore.dev>
References: <238583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238583#issuecomment-1784149613
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada How about I make a PR where we fix the elixir version to 1_14 for all the elixir dependencies in the tree and bump the default version to 1_15?  This also "future-proofs" us so that when 1_16 comes out, we can just bump the default version and not worry about breaking random apps.

We can then do another PR that bumps the elixir version to 1_15 for all the packages that explicitly say they support 1.15, and then we can have as many per-package PRs as we want for the packages where support is unclear?

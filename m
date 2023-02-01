From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 02:05:25 +0000
Message-ID: <209870.c1411341439@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411341439
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, that comment belongs in #213454 not here.  I don't know how you cooked up that branch, but it doesn't contain any commits listing me as the author.

Your review asked me to rebase past f54fac667d710ad7c1971fe33c15db81cdfdb3f2 and resolve the fallout, which I did.   #206907 has declined to rebase past f54fac667d710ad7c1971fe33c15db81cdfdb3f2, so there is no longer a common base commit for testing; I won't resume testing against it until there is.  If it merges first, it will have to be rebased in order to merge, and doing so will allow me to resume testing.

I have resolved the sole issue you mentioned in your review.  Would you care to update it since it is now stale?

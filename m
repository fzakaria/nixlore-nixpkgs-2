From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: mark streamLayerdImage result as isExe
Date: Sat, 03 Oct 2020 05:21:20 +0000
Message-ID: <99375.r501522132@nixpkgs.nixlore.dev>
In-Reply-To: <99375@nixpkgs.nixlore.dev>
References: <99375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99375#pullrequestreview-501522132
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say that I completely understand this PR. It seems like we're trying to achieve a kind of polymorphism. However, that doesn't seem very Nix-y to me; I don't see how that polymorphism would be more preferable over the old boring way of using two different functions to manipulate two different derivations.

However, since you do seem to have a need for it; I prefer not to explicitly approve or disapprove this PR, so with apologies, I prefer someone else to review it.

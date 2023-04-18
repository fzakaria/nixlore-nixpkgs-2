From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Tue, 18 Apr 2023 16:47:41 +0000
Message-ID: <226061.c1513490748@nixpkgs.nixlore.dev>
In-Reply-To: <226061@nixpkgs.nixlore.dev>
References: <226061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061#issuecomment-1513490748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping `nixpkgs` around as a convenience method seems like a good thing, but I agree that these functions have no business depending on a whole flake, if that's what you're going for. Not sure how useful such [interface segregation](https://en.wikipedia.org/wiki/Interface_segregation_principle) is, in this instance.

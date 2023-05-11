From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init backgroundremover at 0.2.1
Date: Thu, 11 May 2023 18:07:25 +0000
Message-ID: <231295.c1544457342@nixpkgs.nixlore.dev>
In-Reply-To: <231295@nixpkgs.nixlore.dev>
References: <231295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231295#issuecomment-1544457342
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew I think some of your style recommendations are excessive and at risk of being overwhelming.  We don't have that level of consistent style across the project, and even the [style rules we do have in the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax) are not widely followed.  Because we don't have a consistent style, being too strict about style can be very offputting for contributors, because one reviewer might tell them style should be one way, and another will tell them something different, which is very arbitrary from the contributor's point of view.

Edit: this code is styled very unusually for a Nixpkgs contribution, to the point where it is probably not easy to read for lots of us who are used to Nixpkgs conventions.  But in review, I think we should focus on things that are already consistent conventions across Nixpkgs, like `meta` is the last argument to `mkDerivation`, rather than things like the ordering of build inputs, which we don't have a consistent convention for.

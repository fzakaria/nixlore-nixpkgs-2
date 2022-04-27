From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Wed, 27 Apr 2022 22:02:54 +0000
Message-ID: <170283.c1111526135@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1111526135
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't help but back @marcan here as that being the *least* Nixpkgs should be doing and follow up with a further comment that @grahamc's point seems relatively null and void, for one specific reason:

> We don't typically evaluate the morals of authors when considering what to include in the package set. If we did, I think it would be very easy to find lots of examples of packaged software which would be also be extremely technically challenging to remove.

This package well and truly is *not* technically challenging to remove and this PR shows that. It begins to feel like an argument akin to "I can't solve racism so there's no point in fighting against it on a case by case basis."

While it may disrupt some users who use nuclear in their configuration, the old functional programming adage seems to apply here: "Avoid 'success at all costs'"

If the cost we're willing to pay for a minor success (avoiding inconveniencing a presumably small segment of users who include nuclear in their configuration) is endorsing discriminatory and toxic individuals, then NixOS and Nixpkgs have failed to be non-discriminatory as much as we want to cite that we don't allow discrimination in our own curated spaces.

If users wish for a centralized repo to package software whose authors engage in hate speech they can certainly create their own repo akin to [guix-unfree](https://github.com/guix-users/guix-nonfree) but it does Nixpkgs a disservice to prioritize success over the well-being of their users and community members, which is the only way I can view the decision to not remove a trivially removable package.

For users who don't view packaging nuclear as an endorsement of an author's views, I can't help but wonder where that line would be drawn: If the package dev put "Installable with Nix!" and a link to NixOS.org right next to a manifesto for their hateful rhetoric in the project's README, would that be enough? Or would it still not be our concern?

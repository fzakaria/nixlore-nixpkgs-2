From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Tue, 29 Mar 2022 00:12:36 +0000
Message-ID: <161098.c1081270201@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1081270201
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of your counterexamples are software

My point is that `nixpkgs` packages contain things other than software. In fact all of my examples are things which are contained in some `nixpkgs` packages. And while your special interest may be in firmware, people with other special interests will appear. In other discussions the topic of fonts has come up already.

> This PR has been open for barely a month.

The first draft of the RFC was a year ago.

> the undocumented interaction where `meta.license` changes what `sourceProvenance` means

This was not meant to be official or part of the spec in any way, I simply thought nobody was going to bother tagging nonfree software's `sourceProvenance`. I regret mentioning it as everything's a lit simpler if we assume there's no relationship between `sourceProvenance` and `license`.

I have really zero interest in credit - I'm trying to explain that I've ended up having to make decisions about all kinds of things where I don't feel I'm the best person to do that.

> I just fear that the PR in its current state will create a lot of confusion down the line.

I think the problem is, though I hate the phrase, "perfect being the enemy of good". I am under no illusion that we're going to create a scheme in its perfect final form before we unleash it to the world. Things can be fixed and iterated upon. We see more than enough tree-wide changes to prove this. I'm mostly interested in getting something that's going to solve the bulk of the problem well enough.

I also have enough experience in creating schemas from my OpenStreetMap days to know that you can spend ages coming up with a watertight perfect schema, but what matters in the end is how people _actually_ tag things. It ends up being as much about ergonomics as precise data representation. Codifying the relationship between licenses and provenance feels quite like when people were trying to argue that a scheme must be able to represent a highway with different _styles_ of streetlight on each side.

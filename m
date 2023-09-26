From: "MTRNord" <MTRNord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Discourse and Discourse plugins
Date: Tue, 26 Sep 2023 07:13:43 +0000
Message-ID: <257294.c1734961584@nixpkgs.nixlore.dev>
In-Reply-To: <257294@nixpkgs.nixlore.dev>
References: <257294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257294#issuecomment-1734961584
X-GitHub-Login: MTRNord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it makes sense to introduce a package-structure like [signal-desktop](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/applications/networking/instant-messengers/signal-desktop) with a beta-package to move faster but letting the user decide features vs. stability? This could also make back-porting easier as things can be tested earlier.

I am torn. On the one hand I see what you mean and agree but on the other hand according to https://meta.discourse.org/t/need-a-better-way-to-explain-what-branch-to-be-on-why-and-what-happens/240342 the [test-passed](https://github.com/discourse/discourse/tree/tests-passed) branch is actually used in production at many pages. And the beta tags afaik are cut from that branch. So weirdly enough, it's considered stable enough that discourse and pages like ansible run it in prod.

So tldr: If we go by how it is run in the wild, the beta stuff seems to generally be agreed upon as stable by people running this at scale.

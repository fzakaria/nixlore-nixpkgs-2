From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Sun, 04 Jul 2021 04:48:48 +0000
Message-ID: <127115.c873521192@nixpkgs.nixlore.dev>
In-Reply-To: <127115@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#issuecomment-873521192
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ianthehenry I saw you mentioned the cross-compilation section of Nixpkgs in [your blog post](https://ianthehenry.com/posts/how-to-learn-nix/nixpkgs-reflection/), I agree the way the section is currently structured is confusing as well and I only managed to make heads or tails of it from various sources online by @matthewbauer, discussions with @Ericson2314 and diving head-first into adding cross-compilation support for a few new targets. Would appreciate any suggestions and/or feedback in this WIP PR. You also may want to check out the nix.dev [tutorial](https://nix.dev/tutorials/cross-compilation#cross-compilation) on cross-compilation.

This section is poignant:

> And I think that, if cross-compilation should work by default for as many packages as possible, it is important to communicate to users how they can make that work, in simple language that can be understood by someone (like me) who has not given a lot of thought to cross-compilation before. I feel like the current state of the documentation is probably illegible to people who don’t already know how it works, and I would venture a guess that this means the “average” Nix user (like me) doesn’t know what they should be doing in order to support it. So I’m just not going to think about it, and hope that it works.

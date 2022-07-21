From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ferium: 4.1.5 -> 4.1.8
Date: Thu, 21 Jul 2022 13:52:11 +0000
Message-ID: <182275.c1191513701@nixpkgs.nixlore.dev>
In-Reply-To: <182275@nixpkgs.nixlore.dev>
References: <182275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182275#issuecomment-1191513701
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for being so pedantic, but do you mind reordering them to:
> 
> 1. bumping the package
> 2. installing the shell completions
> 3. adding yourself as a maintainer
> 
> My reasoning for this is that the bump is the main reason for this PR, the shell completions change the package, and the addition of a maintainer doesn't change the package. Thanks!

I fail to see how this may be helpful. I read it as:

1. I set myself up to be a maintainer for this package, committing to keep it up to date and ensure it is not broken.
2. I now update it 4.1.5 -> 4.1.8 to get it to the latest version.
3. I add in a feature i have been working on for the past week to get completions built in to the nix package.

So I add myself as maintainer -> upgrade -> add a few feature.
It would be a bit weird to upgrade, add a new feature, but then say after the fact that I am now a maintainer after I added those changes. As then there would exist a state of the file where changes i maintain exist without my name attached to them outside of looking it up in git.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [haskell-updates] release-haskell.nix: include nixos tests for xmonad
Date: Thu, 19 May 2022 13:46:51 +0000
Message-ID: <173576.c1131714521@nixpkgs.nixlore.dev>
In-Reply-To: <173576@nixpkgs.nixlore.dev>
References: <173576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173576#issuecomment-1131714521
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think #155478 already added instructions for version 0.17.0. We could remove the old ones now, or adjust the order to make the variant for older versions a comment instead?

Since we ship 0.16 no longer, the old version can go, I think. We could in theory add an 0.16 attribute for users to choose manually if they don't want to update, not sure if you as a maintainer think that's a good idea.

We probably should also get a release notes entry for 22.05 in, as this update is surely going to bite users.

It'd be great if you or someone familiar with xmonad can send a PR for the doc updates / release notes. I'm not familiar with xmonad and documenting changes is a bit harder than poking a test until it succeeds :)

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{sudo,-rs}: revert sudo-rs, make own module
Date: Sat, 23 Sep 2023 11:49:01 +0000
Message-ID: <256491.c1732291409@nixpkgs.nixlore.dev>
In-Reply-To: <256491@nixpkgs.nixlore.dev>
References: <256491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256491#issuecomment-1732291409
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I'm still in favor of outright reverting the original change as per https://github.com/NixOS/nixpkgs/pull/256472, and rebasing this so that we have enough time to build consensus around this change.

But since consensus already seems to be forming around this PR, I'm also fine with merging this.

Whatever we do, we'll need to act fast, when the regressions are already starting. So I suggest we merge this with or without @nbraud's approval, @mkg20001 @RaitoBezarius 

I'll wait for activity on this PR for a couple of hours, otherwise, I'll commit the outright revert from https://github.com/NixOS/nixpkgs/pull/256472 in the evening in a few hours, since that seems a little more low-risk.

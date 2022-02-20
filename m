From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:15:23 +0000
Message-ID: <160960.rc810551743@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810551743
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

> Steam is self-updating in nixpkgs because valve only distributes a few latest versions of the client iirc.

And it is often the case that the last few versions of MultiMC are the only ones that actually still work. I don't see how that situation is any different just because the previous broken versions are still distributed. Who would want to use software that is no longer functional?

As for Discord, having to wait for packagers to update it whenever they decide to "break" the previous version is a major pain point for me and lots of other people and I would appreciate if that self updated too.

I expect my NixOS system to continue functioning if I change nothing, and these packages that end up with broken old versions do not allow that.

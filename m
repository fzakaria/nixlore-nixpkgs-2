From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 21:14:24 +0000
Message-ID: <160960.rc810685357@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810685357
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

I don't see any branding issues here, only that you're not actually packaging multimc in a reproducible way. The download of the binary should be locked to a specific revision. I imagine discussion around this topic would go in the same direction regardless of the linux distribution who's repos you'd be trying to introduce such a package into.

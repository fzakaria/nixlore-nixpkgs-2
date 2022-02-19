From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 23:47:18 +0000
Message-ID: <160960.rc810549865@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.19ca270d695e@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.19ca270d695e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810549865
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

This kind of impurity is disgusting, worse than a fixed-output derivation. I don't think we should be allowing something like this in nixpkgs. If you want to control the version of the software you are distributing to users, please provide an upstream flake for others to use instead.

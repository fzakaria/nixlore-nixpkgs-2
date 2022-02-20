From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:03:06 +0000
Message-ID: <160960.rc810550930@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810550930
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

I think disgusting is a bit harsh here. You'll find other self-updating software in nixpkgs already, like Steam. I don't think it's reasonable to expect all software to conform perfectly, and one of NixOS's advantages is that it can still find a place for that software to fit in.

Ultimately whether to include this or not should be a question of practicality, and not some ideal of purity. The question is whether we inconvenience people by making them add an unofficial overlay, or give them the convenience of an official package in nixpkgs. I would prefer the latter.

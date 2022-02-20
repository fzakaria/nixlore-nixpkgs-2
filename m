From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 09:17:15 +0000
Message-ID: <160960.rc810593990@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810593990
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

> > Steam is self-updating in nixpkgs because valve only distributes a few latest versions of the client iirc.
>
> And it is often the case that the last few versions of MultiMC are the only ones that actually still work. I don't see how that situation is any different just because the previous broken versions are still distributed.

The situation is different because Steam is not FOSS. MultiMC goes against the ideas of FOSS software by imposing restrictions like this on package repositories.

Restrictions on branding material is a little annoying, but understandable.

Trying to add an unreproducible FOSS package to a package repository that focuses on being reproducible, however? That sure is something else.

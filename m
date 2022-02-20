From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:08:44 +0000
Message-ID: <160960.rc810551281@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810551281
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

Steam is self-updating in nixpkgs because valve only distributes a few latest versions of the client iirc. Steam breaks every once in a while as it starts depending on new libraries as a result of that. Discord is a good example of self-updating software we have to "work" around but can still provide pinned revisions for because upstream provides a history of old versions.

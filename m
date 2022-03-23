From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Wed, 23 Mar 2022 23:20:37 +0000
Message-ID: <160960.rc833796937@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r833796937
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

> The download of the binary should be locked to a specific revision.

I agree. In particular there is a huge difference between e.g. firefox-bin and steam-bin which both don't modify the binary itself. Sure steam downloads and runs games if you instruct it to but it doesn't just run arbitrary code out of nowhere.

This in turn makes this pretty useless as then you could also build from source.

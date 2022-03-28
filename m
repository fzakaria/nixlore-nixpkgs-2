From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:39:19 +0000
Message-ID: <165978.rc836441626@nixpkgs.nixlore.dev>
In-Reply-To: <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836441626
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/feature-freeze-teams.pl b/maintainers/scripts/feature-freeze-teams.pl
> @@ -0,0 +1,94 @@
> +#!/usr/bin/env nix-shell

Ugh, perl. Can we write this in something more approachable, like python, so people feel empowered to change this script?

I think this was one of the main reasons on why we switched to using python for the VM test framework.

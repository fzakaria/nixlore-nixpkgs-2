From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 15:51:13 +0000
Message-ID: <184978.rc936830156@nixpkgs.nixlore.dev>
In-Reply-To: <184978.rc936610002@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.rc936610002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r936830156
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/update.sh b/pkgs/applications/networking/cluster/cmctl/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell

> And now we can replace this entire script with nix-update.

Will the commit hash work as expected?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Sat, 13 Aug 2022 23:30:54 +0000
Message-ID: <184978.rc945208405@nixpkgs.nixlore.dev>
In-Reply-To: <184978.rc936610002@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.rc936610002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r945208405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/update.sh b/pkgs/applications/networking/cluster/cmctl/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell

We don't need the commit hash. It is just informational and makes things harder.

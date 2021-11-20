From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Sat, 20 Nov 2021 18:20:10 +0000
Message-ID: <146601.rc753700249@nixpkgs.nixlore.dev>
In-Reply-To: <146601.rc753598220@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev> <146601.rc753598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#discussion_r753700249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh b/pkgs/os-specific/linux/apparmor/fix-rc.apparmor.functions.sh
> @@ -1,3 +1,4 @@
> +# shellcheck shell=bash

> What would be an acceptable mechanism for enforcing that?

Probably a GitHub Action.

> Re. your suggested change, why should this script be treated as sh?

It is already sh compatible. I am not sure how to handle this properly but not every sh file in the repo is a bash file.

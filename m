From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud20: init
Date: Tue, 06 Oct 2020 08:20:05 +0000
Message-ID: <99596.rc500091080@nixpkgs.nixlore.dev>
In-Reply-To: <99596.rc499380164@nixpkgs.nixlore.dev>
References: <99596@nixpkgs.nixlore.dev> <99596.rc499380164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99596#discussion_r500091080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -330,37 +330,27 @@ in {
> [...]
> -
> -          You're currently deploying an older version of Nextcloud. This may be needed
> -          since Nextcloud doesn't allow major version upgrades that skip multiple
> -          versions (i.e. an upgrade from 16 is possible to 17, but not 16 to 18).
> -
> -          It is assumed that Nextcloud will be upgraded from version 16 to 17.
> +      warnings = let
> +        upgradeWarning = major: latest: nixos:

I have no strong opinion on this anyhow. The rest of the PR looks good from a cursory glance.

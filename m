From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Fri, 12 Aug 2022 17:30:27 +0000
Message-ID: <185258.rc944671787@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r944671787
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql b/nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql
> @@ -0,0 +1,12228 @@
> +-- MariaDB dump 10.19  Distrib 10.6.8-MariaDB, for Linux (x86_64)

This is a quite huge file. I do not think it would be a good idea to add this to already bloated nixpkgs. Can this instead be fetched from an external location using a fetcher derivation?

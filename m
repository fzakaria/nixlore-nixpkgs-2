From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 28 Aug 2023 13:10:07 +0000
Message-ID: <119132.rc1307405417@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611532535@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611532535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1307405417
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

I just realised, that mkYarnPackage doesn't require any of package.json, yarn.lock and yarn.nix to be accessible at eval time (anymore). Even yarn.nix can be generated at build time! I changed this and made the package a lot lighther this way.

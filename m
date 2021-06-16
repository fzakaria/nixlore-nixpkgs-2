From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 01:17:48 +0000
Message-ID: <126894.rc652277075@nixpkgs.nixlore.dev>
In-Reply-To: <126894.r684637765@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.r684637765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652277075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
> @@ -6,10 +6,11 @@
>  # files.
>  
>  stdenv.mkDerivation rec {
> -  name = "autoconf-2.71";
> +  pname = "autoconf";

I think we should move this one change into a PR that targets staging. I have the hope that all other rebuilds combined are below 500 packages so we can merge it directly into master.

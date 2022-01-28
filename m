From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: 1.4 -> 2.0
Date: Fri, 28 Jan 2022 22:14:19 +0000
Message-ID: <157108.rc794923405@nixpkgs.nixlore.dev>
In-Reply-To: <157108.patch.4faffdd2779d@nixpkgs.nixlore.dev>
References: <157108@nixpkgs.nixlore.dev> <157108.patch.4faffdd2779d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157108#discussion_r794923405
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -13,17 +13,20 @@
>  , nbdSupport ? !stdenv.isDarwin, libnbd
>  , textStylingSupport ? true
>  , dejagnu
> +
> +# update script only

The good old spoiler comment

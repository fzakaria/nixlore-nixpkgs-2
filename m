From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Sun, 18 Jun 2023 13:08:31 +0000
Message-ID: <238407.rc1233278933@nixpkgs.nixlore.dev>
In-Reply-To: <238407.rc1233270386@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev> <238407.rc1233270386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#discussion_r1233278933
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -1,10 +1,20 @@
> [...]
>  , name ? null
>  , version ? null
> +, description ? null
> +, homepage ? null
>  }:
> +let
> +  # TODO: do something better
> +  licenseMap = {

I see https://github.com/nextcloud/bookmarks/blob/master/COPYING so I think this is a nc4nix improvement maybe? It should get SPDX IDs as much as possible.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Sat, 24 Jun 2023 09:58:17 +0000
Message-ID: <238407.rc1240673320@nixpkgs.nixlore.dev>
In-Reply-To: <238407.rc1233270386@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev> <238407.rc1233270386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#discussion_r1240673320
X-GitHub-Login: Ma27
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

cc @armijnhemel

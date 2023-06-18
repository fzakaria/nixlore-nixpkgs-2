From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Sun, 18 Jun 2023 12:15:40 +0000
Message-ID: <238407.rc1233270386@nixpkgs.nixlore.dev>
In-Reply-To: <238407.patch.9a62a468740f@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev> <238407.patch.9a62a468740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#discussion_r1233270386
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

@alyssais could I have your opinion on approximating licenses this way? Is this bad or is there a way to make it OK?

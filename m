From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Thu, 29 Sep 2022 10:20:41 +0000
Message-ID: <191079.rc983353257@nixpkgs.nixlore.dev>
In-Reply-To: <191079.rc980386954@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.rc980386954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r983353257
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -78,6 +79,9 @@ let
>    siteOpts = { lib, name, ... }:
>      {
>        options = {
> +
> +        enable = mkEnableOption (lib.mdDoc "Wordpress web application.");

Can you please give an example where mkEnableOption is set default = true? Couldn't find something like this in Dokuwiki, Nextcloud or Onlyoffice module :O

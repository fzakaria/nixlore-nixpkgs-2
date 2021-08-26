From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow customizing config.gateway.json for Unifi
Date: Thu, 26 Aug 2021 11:14:58 +0000
Message-ID: <107296.rc696531535@nixpkgs.nixlore.dev>
In-Reply-To: <107296.rc549324923@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev> <107296.rc549324923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296#discussion_r696531535
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -28,10 +28,36 @@ let
> [...]
> +  ) cfg.sites);
>  in
>  {
>  
>    options = {
> +    services.unifi.sites = mkOption {
> +      description = "Site configuration";
> +      default = {};

Sounds good!

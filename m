From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Tue, 21 Feb 2023 20:40:18 +0000
Message-ID: <217536.rc1113544645@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1113490479@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1113490479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1113544645
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +271,15 @@ in
>        '';
>      };
>  
> +    enableReload = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = lib.mdDoc ''

But that’s consistent with the rest of the module (I could also remove the `with lib;` at the top if you think that’s better, and add `lib.` wherever needed).

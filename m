From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 18 Jan 2023 21:15:52 +0000
Message-ID: <211169.rc1080564427@nixpkgs.nixlore.dev>
In-Reply-To: <211169.rc1074035882@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.rc1074035882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1080564427
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

I've changed the default to `false` as you suggested with 357c2f3548087112b33eb175bd8d074492a418f4

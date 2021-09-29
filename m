From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Wed, 29 Sep 2021 18:12:52 +0000
Message-ID: <139948.rc718769702@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.76466d47213f@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.76466d47213f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r718769702
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -129,6 +133,16 @@ in
>        '';
>      };
>  
> +    jibri.enable = mkOption {
> +      type = bool;
> +      default = false;
> +      description = ''
> +        Whether to enable a Jibri instance and configure it to connect to Prosody.

Probably add a warning here to clarify that this is not supported procedure? :p

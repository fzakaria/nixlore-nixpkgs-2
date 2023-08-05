From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init
Date: Sat, 05 Aug 2023 12:21:43 +0000
Message-ID: <246842.rc1285040591@nixpkgs.nixlore.dev>
In-Reply-To: <246842.patch.3a1f5757b968@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev> <246842.patch.3a1f5757b968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842#discussion_r1285040591
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -0,0 +1,199 @@
> [...]
> +      description = lib.mdDoc ''
> +        List of Systemd services to require and wait for when starting the application service.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.mautrix-whatsapp.settings = {

Can't these be set in the default section above? (which is done in the mautrix-telegram module)

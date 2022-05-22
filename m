From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Sun, 22 May 2022 10:27:07 +0000
Message-ID: <171053.rc878836853@nixpkgs.nixlore.dev>
In-Reply-To: <171053.patch.585489664030@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.patch.585489664030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878836853
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -110,7 +122,9 @@ in
> [...]
>              ${optionalString cfg.emoji "--emoji"} \
>              ${optionalString cfg.h1-title "--h1-title"} \
> +            ${optionalString cfg.no-edit "--no-edit"} \
>              ${optionalString (cfg.allowUploads != null) "--allow-uploads ${cfg.allowUploads}"} \
> +            ${optionalString (cfg.user-icons != null) "--user-icons ${cfg.user-icons}"} \
>              ${cfg.stateDir}
>          '';
>        };

Would you mind listing yourself as a maintainer of the module as well?

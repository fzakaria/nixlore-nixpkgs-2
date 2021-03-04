From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Thu, 04 Mar 2021 21:14:17 +0000
Message-ID: <113994.rc587830110@nixpkgs.nixlore.dev>
In-Reply-To: <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.patch.58ce51ed06ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r587830110
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,162 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Open ports in the firewall for the server.
> +        '';
> +      };
> +
> +      settings = {

if the option is called settings, it should respect RFC42 https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md

It looks like the format for the configuration file is INI, so it should be easy.

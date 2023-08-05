From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 12:37:30 +0000
Message-ID: <247118.rc1285044376@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285044376
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,343 @@
> [...]
> +          NETBIRD_AUTH_SUPPORTED_SCOPES = [ "openid" "profile" "email" "offline_access" "api" ];
> +          NETBIRD_AUTH0_DOMAIN = "";
> +          NETBIRD_USE_AUTH0 = true;
> +
> +          NETBIRD_AUTH_DEVICE_AUTH_ENDPOINT = "";
> +        }
> +      '';
> +      description = lib.mdDoc ''Configuration settings for netbird. List of strings [ a b ] will be concatenated as "a b"'';

There should be a link to the documentation describing these options.

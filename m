From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak appdaemon
Date: Wed, 18 Nov 2020 19:48:50 +0000
Message-ID: <104173.rc526374910@nixpkgs.nixlore.dev>
In-Reply-To: <104173.rc526342591@nixpkgs.nixlore.dev>
References: <104173@nixpkgs.nixlore.dev> <104173.rc526342591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104173#discussion_r526374910
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -4,61 +4,62 @@ let
> [...]
> +      --replace "pytz==2019.3" "pytz" \
> +      --replace "aiohttp==3.6.2" "aiohttp>=3.6" \
> +      --replace "iso8601==0.1.12" "iso8601>=0.1" \
> +      --replace "azure==4.0.0" "azure-mgmt-compute
> +    azure-mgmt-storage
> +    azure-mgmt-resource
> +    azure-keyvault-secrets
> +    azure-storage-blob" \

Opened an issue there, thank you

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow recommended proxy settings to be enabled per location
Date: Mon, 13 Jun 2022 02:12:32 +0000
Message-ID: <176979.rc895279183@nixpkgs.nixlore.dev>
In-Reply-To: <176979.rc895250240@nixpkgs.nixlore.dev>
References: <176979@nixpkgs.nixlore.dev> <176979.rc895250240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176979#discussion_r895279183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -423,7 +423,7 @@ in
>          default = false;
>          type = types.bool;
>          description = "
> -          Enable recommended proxy settings.
> +          Whether to enable recommended proxy settings if a vhost does not specify the option manually.

Looks good 👍

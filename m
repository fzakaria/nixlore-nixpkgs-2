From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow recommended proxy settings to be enabled per location
Date: Sun, 12 Jun 2022 13:10:32 +0000
Message-ID: <176979.rc895172565@nixpkgs.nixlore.dev>
In-Reply-To: <176979.patch.6c53004840e8@nixpkgs.nixlore.dev>
References: <176979@nixpkgs.nixlore.dev> <176979.patch.6c53004840e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176979#discussion_r895172565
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
> +          Enable recommended proxy settings by default.

It isn't going to be immediately obvious to everyone that this can be overridden from this text, so maybe just make mention of the virtual host option?

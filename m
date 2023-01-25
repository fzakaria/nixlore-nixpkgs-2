From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 25 Jan 2023 16:29:14 +0000
Message-ID: <206983.rc1086867518@nixpkgs.nixlore.dev>
In-Reply-To: <206983.patch.e965c5cc5f9b@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev> <206983.patch.e965c5cc5f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#discussion_r1086867518
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -18,26 +18,20 @@ let
> [...]
>        rev = "refs/tags/v${version}";
> -      sha256 = "sha256-KhnxD5pjlEIgISl4RMbhLCDwgUDfGFRi88ZcP1ndMhI=";
> +      sha256 = "sha256-M/CbnlnRaWuwcJJofY5mPpVTl9zYrApsXqV9hilNyvw=";
>      };
>  
>      patches = [
>        # Allow setting the STATIC_ROOT from within the configuration and setting a custom redis URL
>        ./config.patch

Did we try to upstream this?

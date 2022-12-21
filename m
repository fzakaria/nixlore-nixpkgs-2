From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Wed, 21 Dec 2022 19:24:52 +0000
Message-ID: <196154.rc1054763774@nixpkgs.nixlore.dev>
In-Reply-To: <196154.rc996321753@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev> <196154.rc996321753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#discussion_r1054763774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -56,7 +56,7 @@ let
>      REDIRECT_STATUS   = "200";
>    };
>  
> -  recommendedProxyConfig = pkgs.writeText "nginx-recommended-proxy-headers.conf" ''
> +  recommendedProxyConfig = ''

#207140

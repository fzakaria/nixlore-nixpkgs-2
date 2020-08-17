From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Mon, 17 Aug 2020 07:43:34 +0000
Message-ID: <95573.rc471299061@nixpkgs.nixlore.dev>
In-Reply-To: <95573.rc471297783@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev> <95573.rc471297783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#discussion_r471299061
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -18,12 +19,26 @@ let
>  in
>  
>  {
> +  fastcgi-cache-purge = throw "module fastcgi-cache-purge renamed to cache-purge";
> +  ngx_aws_auth = throw "module fastcgi-cache-purge renamed to aws-auth";

Fixed.

From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Tue, 15 Nov 2022 02:01:14 +0000
Message-ID: <198529.rc1022241010@nixpkgs.nixlore.dev>
In-Reply-To: <198529.rc1020813533@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev> <198529.rc1020813533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#discussion_r1022241010
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -449,6 +449,24 @@ in
>          '';
>        };
>  
> +      defaultHTTPListenPort = mkOption {
> +        type = types.port;
> +        default = 80;
> +        example = 80;

Updated.

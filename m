From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Sat, 12 Nov 2022 22:29:14 +0000
Message-ID: <198529.rc1020813533@nixpkgs.nixlore.dev>
In-Reply-To: <198529.patch.81cd6b06f96c@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev> <198529.patch.81cd6b06f96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#discussion_r1020813533
X-GitHub-Login: SuperSandro2000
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

```suggestion
        example = 8080;
```

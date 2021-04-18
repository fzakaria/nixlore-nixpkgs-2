From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic package and boringssl update
Date: Sun, 18 Apr 2021 17:04:53 +0000
Message-ID: <119813.rc615426502@nixpkgs.nixlore.dev>
In-Reply-To: <119813.patch.953079454860@nixpkgs.nixlore.dev>
References: <119813@nixpkgs.nixlore.dev> <119813.patch.953079454860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119813#discussion_r615426502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -151,6 +151,18 @@ with lib;
> [...]
>      };
> 
> +    http3 = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable HTTP 3.
> +        This requires <literal>services.nginx.package = pkgs.nginxQuic;</literal>

```suggestion
        This requires using <literal>pkgs.nginxQuic</literal> package
        which can be achived by setting <literal>services.nginx.package = pkgs.nginxQuic;</literal>.
```

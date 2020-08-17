From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Mon, 17 Aug 2020 07:40:50 +0000
Message-ID: <95573.rc471297783@nixpkgs.nixlore.dev>
In-Reply-To: <95573.patch.5c70c5eeaa27@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev> <95573.patch.5c70c5eeaa27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#discussion_r471297783
X-GitHub-Login: Mic92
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

Nitpick: Just to make it a sentence:

```suggestion
  fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
  ngx_aws_auth = throw "fastcgi-cache-purge was renamed to aws-auth";
```

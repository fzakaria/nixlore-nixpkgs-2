From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Sat, 22 Apr 2023 16:31:27 +0000
Message-ID: <208161.rc1174435783@nixpkgs.nixlore.dev>
In-Reply-To: <208161.patch.50b8c237b763@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev> <208161.patch.50b8c237b763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#discussion_r1174435783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -126,6 +162,13 @@ let self = {
>        rev = "2.5.1";
>        sha256 = "0va4jz36mxj76nmq05n3fgnpdad30cslg7c10vnlhdmmic9vqncd";
>      };
> +
> +    meta = with lib; {
> +      description = "Adds ability to purge content from FastCGI, proxy, SCGI and uWSGI caches";
> +      homepage = "https://github.com/nginx-modules/ngx_cache_purge";
> +      license = with licenses; [ bsd3 ];

```suggestion
      license = with licenses; [ bsd2 ];
```

From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpd, nixos/httpd: set lua paths
Date: Sun, 17 Jan 2021 22:11:26 +0000
Message-ID: <107649.rc559245999@nixpkgs.nixlore.dev>
In-Reply-To: <107649.rc559056517@nixpkgs.nixlore.dev>
References: <107649@nixpkgs.nixlore.dev> <107649.rc559056517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107649#discussion_r559245999
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -326,6 +333,8 @@ let
>  
>      ${sslConf}
>  
> +    ${if cfg.package.luaSupport then luaSetPaths else ""}

I have adapted this in another pull request that I opened recently on this topic again.

https://github.com/NixOS/nixpkgs/pull/108511

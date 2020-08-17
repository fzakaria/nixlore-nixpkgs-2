From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Mon, 17 Aug 2020 07:13:37 +0000
Message-ID: <95573.rc471284736@nixpkgs.nixlore.dev>
In-Reply-To: <95573.rc471265300@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev> <95573.rc471265300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#discussion_r471284736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -326,6 +326,8 @@ mapAliases ({
>    neutral-style = throw "neural-style has been removed, as the upstream project has been abandoned"; # added 2020-03-28
>    nfsUtils = nfs-utils;  # added 2014-12-06
>    nginxUnstable = nginxMainline; # added 2018-04-25
> +  nginxModules.fastcgi-cache-purge = nginxModules.cache-purge; # added 2020.08.16
> +  nginxModules.ngx_aws_auth = nginxModules.aws-auth; # added 2020.08.16

Just to confirm adding a `throw` for the old attribute name in `pkgs/servers/http/nginx/modules.nix` did not work?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: ran ./maintainers/scripts/update_redirected_urls.sh
Date: Fri, 27 Nov 2020 00:24:16 +0000
Message-ID: <101464.rc531261152@nixpkgs.nixlore.dev>
In-Reply-To: <101464.rc510878736@nixpkgs.nixlore.dev>
References: <101464@nixpkgs.nixlore.dev> <101464.rc510878736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101464#discussion_r531261152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -89724,7 +89724,7 @@ in
>      buildInputs = globalBuildInputs;
>      meta = {
>        description = "Production process manager for Node.JS applications with a built-in load balancer.";
> -      homepage = http://pm2.keymetrics.io/;
> +      homepage = https://pm2.keymetrics.io/;

I force pushed this suggestion and resolved the merge conflicts to get this merged.

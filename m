From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.14.1 -> 4.2.1
Date: Sun, 28 Mar 2021 19:20:53 +0000
Message-ID: <117869.rc602920413@nixpkgs.nixlore.dev>
In-Reply-To: <117869.patch.a04b24323793@nixpkgs.nixlore.dev>
References: <117869@nixpkgs.nixlore.dev> <117869.patch.a04b24323793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117869#discussion_r602920413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
> @@ -3,16 +3,16 @@
> [...]
>      matomo = {
> -      version = "3.14.1";
> -      sha256 = "0gp6v797118z703nh0p77zvsizvdg0c2jkn26996d4sqw5pa78v3";
> +      version = "4.2.1";
> +      sha256 = "d3ea7572c5b42f2636da89b9c15dd7ae16da1d06dab0cea2ed93304a960277ac";
>      };
>  
>      matomo-beta = {

This should be moved to `aliases.nix` if it doesn not actually refer to a beta anymore.

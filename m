From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: unstable-2023-04-21 -> unstable-2023-05-19
Date: Mon, 29 May 2023 20:03:25 +0000
Message-ID: <234673.rc1209535775@nixpkgs.nixlore.dev>
In-Reply-To: <234673.rc1209030372@nixpkgs.nixlore.dev>
References: <234673@nixpkgs.nixlore.dev> <234673.rc1209030372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234673#discussion_r1209535775
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -7,13 +7,13 @@
>  
>  nimPackages.buildNimPackage rec {
>    pname = "nitter";
> -  version = "unstable-2023-04-21";
> +  version = "unstable-2023-05-19";

This now makes more sense, thanks :O

With a browser in UTC time, it is showing "May 20, 2023, 12:10 AM UTC".
This is a small detail, we can merge this in EDT timezone unless there is a explicit policy in NixPkgs to use UTC timezone?

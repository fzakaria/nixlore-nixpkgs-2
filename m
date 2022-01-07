From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: Drop old deprecated interface
Date: Fri, 07 Jan 2022 17:47:14 +0000
Message-ID: <152674.rc780426384@nixpkgs.nixlore.dev>
In-Reply-To: <152674.patch.bc700b12075c@nixpkgs.nixlore.dev>
References: <152674@nixpkgs.nixlore.dev> <152674.patch.bc700b12075c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152674#discussion_r780426384
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -15,15 +15,12 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
>        services.httpd.logPerVirtualHost = true;
>  
> -      services.wordpress = {
> -        # Test support for old interface
> +      services.wordpress.sites = {
>          "site1.local" = {
> -          database.tablePrefix = "site1_";
> +          database.tablePrefix = "site2_";

any reason this is changed?

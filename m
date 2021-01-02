From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 0.7.1
Date: Sat, 02 Jan 2021 17:13:46 +0000
Message-ID: <107147.rc550901191@nixpkgs.nixlore.dev>
In-Reply-To: <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev> <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147#discussion_r550901191
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -55,6 +55,7 @@ let
>  
>      # Packages that don't fit the default model
>      ansible = callPackage ./ansible {};
> +    checkly = callPackage ./checkly {};

Why doesn't this fit the default model? I don't see anything specific.

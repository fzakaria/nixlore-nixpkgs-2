From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Thu, 23 Mar 2023 19:13:49 +0000
Message-ID: <199157.rc1146706383@nixpkgs.nixlore.dev>
In-Reply-To: <199157.rc1131125824@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.rc1131125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1146706383
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2703,6 +2703,18 @@ let
>  
>        ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
>  
> +      vscjava.vscode-gradle = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2022110200";

Sorry @superherointj and @ShamrockLee I'm an idiot and can't read, for some reason I switched `name` and `publisher` while making my changes 🤦🏻‍♂️.

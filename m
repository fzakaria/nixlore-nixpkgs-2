From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Sat, 20 May 2023 07:42:26 +0000
Message-ID: <229173.rc1199575079@nixpkgs.nixlore.dev>
In-Reply-To: <229173.rc1199178320@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev> <229173.rc1199178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#discussion_r1199575079
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24195,6 +24195,10 @@ with pkgs;
>  
>    vcg = callPackage ../development/libraries/vcg { };
>  
> +  vencord = callPackage ../misc/vencord { };
> +
> +  vencord-web-extension = callPackage ../misc/vencord { buildWebExtension = true; };

Not quite sure. These are really two different build modes at the end.

`buildWebExtension = true;` will only build the web extension (for webcord), while `buildWebExtension = false;` will only build the variant for Discord

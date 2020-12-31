From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Thu, 31 Dec 2020 21:14:36 +0000
Message-ID: <107834.rc550692036@nixpkgs.nixlore.dev>
In-Reply-To: <107834.rc550689072@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev> <107834.rc550689072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#discussion_r550692036
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8744,7 +8744,7 @@ in
>  
>    fish = callPackage ../shells/fish { };
>  
> -  fish-foreign-env = callPackage ../shells/fish/fish-foreign-env { };
> +  fishPlugins = recurseIntoAttrs (callPackage ../misc/fish-plugins { });

Indeed. I moved the directory as suggested and amended.

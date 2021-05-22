From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Sat, 22 May 2021 16:09:44 +0000
Message-ID: <123805.rc637421232@nixpkgs.nixlore.dev>
In-Reply-To: <123805.rc636394059@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev> <123805.rc636394059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#discussion_r637421232
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16846,6 +16846,8 @@ in
>  
>    microsoft_gsl = callPackage ../development/libraries/microsoft_gsl { };
>  
> +  microsoft-edge-beta = callPackage ../applications/networking/browsers/microsoft-edge { gconf = gnome2.GConf; };

Both `chromium` and `google-chrome` have this dependency. It seems like upstream dropped GConf in favor of gsettings in 2017, though.

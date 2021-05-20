From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge-beta: init at 91.0.864.27
Date: Thu, 20 May 2021 19:04:48 +0000
Message-ID: <123805.rc636394059@nixpkgs.nixlore.dev>
In-Reply-To: <123805.patch.b59cdb74404c@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev> <123805.patch.b59cdb74404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805#discussion_r636394059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16846,6 +16846,8 @@ in
>  
>    microsoft_gsl = callPackage ../development/libraries/microsoft_gsl { };
>  
> +  microsoft-edge-beta = callPackage ../applications/networking/browsers/microsoft-edge { gconf = gnome2.GConf; };

cc @NixOS/gnome is there a better alternative to using something from gnome2?

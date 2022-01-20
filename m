From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis-theme: add withWallpapers option
Date: Thu, 20 Jan 2022 19:08:55 +0000
Message-ID: <155908.rc789073351@nixpkgs.nixlore.dev>
In-Reply-To: <155908.patch.b3e385753b0f@nixpkgs.nixlore.dev>
References: <155908@nixpkgs.nixlore.dev> <155908.patch.b3e385753b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155908#discussion_r789073351
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
> @@ -6,6 +6,7 @@
>  , gtk-engine-murrine
>  , sassc
>  , tweaks ? [ ] # can be "solid" "compact" "black" "primary"
> +, wallpapers ? false

Could we name this something like `withWallpapers` instead? It's a bit more descriptive of the options type.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Wed, 10 Nov 2021 12:30:51 +0000
Message-ID: <144411.rc746541546@nixpkgs.nixlore.dev>
In-Reply-To: <144411.rc741904662@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev> <144411.rc741904662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#discussion_r746541546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "desktop-widget";
> +    rev = "1652fc89aa16dcf652422c4c3dfe1095e6286b7d";
> +    sha256 = "sha256-QBQBtBSj+J87yAQhYMOrJTUCee3ebJhVc4Y/7EyBDes=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {

That most likely won't work with nix and we need to replicate that in the right rustPlaform function.

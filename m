From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-frog: propagate `gi` for pygobject
Date: Mon, 15 Aug 2022 11:42:43 +0000
Message-ID: <186056.rc945648028@nixpkgs.nixlore.dev>
In-Reply-To: <186056.patch.c55e22f6adfa@nixpkgs.nixlore.dev>
References: <186056@nixpkgs.nixlore.dev> <186056.patch.c55e22f6adfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186056#discussion_r945648028
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-frog/default.nix b/pkgs/applications/misc/gnome-frog/default.nix
> @@ -53,9 +53,12 @@ python3Packages.buildPythonApplication rec {
>      wrapGAppsHook4
>    ];
>  
> +  propagatedNativeBuildInputs = [

nativeBuildInputs seems enough

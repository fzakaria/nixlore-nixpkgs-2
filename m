From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playonlinux: fix crash on open file (GSettings)
Date: Sat, 12 Feb 2022 18:36:04 +0000
Message-ID: <159331.rc805190659@nixpkgs.nixlore.dev>
In-Reply-To: <159331.rc805003545@nixpkgs.nixlore.dev>
References: <159331@nixpkgs.nixlore.dev> <159331.rc805003545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159331#discussion_r805190659
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
> @@ -76,7 +78,7 @@ in stdenv.mkDerivation {
>      ./0001-fix-locale.patch
>    ];
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper glib wrapGAppsHook ];

I was not aware of this, thanks! It should be fine now.

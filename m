From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add gsettings-desktop-schemas to FHS env
Date: Sun, 22 May 2022 22:52:36 +0000
Message-ID: <173811.rc878936953@nixpkgs.nixlore.dev>
In-Reply-To: <173811.patch.5d89f3c0fa15@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev> <173811.patch.5d89f3c0fa15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811#discussion_r878936953
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -111,6 +112,9 @@ in buildFHSUserEnv rec {
>      gdk-pixbuf
>      fontconfig
>  
> +    # Hadean Lands dependecies
> +    gsettings-desktop-schemas

Move this to commontargetpkgs and add(don't move) gtk3 there

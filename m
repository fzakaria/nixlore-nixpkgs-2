From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmedcon: 0.21.0 -> 0.21.2, fix meta.platforms
Date: Fri, 05 Nov 2021 16:44:09 +0000
Message-ID: <144751.rc743820885@nixpkgs.nixlore.dev>
In-Reply-To: <144751.patch.3097a4349620@nixpkgs.nixlore.dev>
References: <144751@nixpkgs.nixlore.dev> <144751.patch.3097a4349620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144751#discussion_r743820885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://xmedcon.sourceforge.io/Main/HomePage";
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ arianvp flokli ];
> -    platforms = with platforms; [ darwin linux ];
> +    platforms = platforms.darwin ++ platforms.linux;

This should be unix.

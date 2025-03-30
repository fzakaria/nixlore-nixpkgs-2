From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Sun, 30 Mar 2025 18:17:02 +0000
Message-ID: <257489.rc2020221970@nixpkgs.nixlore.dev>
In-Reply-To: <257489.patch.a941126bb0b5@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.patch.a941126bb0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r2020221970
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midisheetmusic/package.nix b/pkgs/by-name/mi/midisheetmusic/package.nix
> @@ -74,7 +99,7 @@ stdenv.mkDerivation {
>      mainProgram = "midisheetmusic.mono.exe";
>      homepage = "http://midisheetmusic.com";
>      license = licenses.gpl2;
> -    maintainers = [ ];
> +    maintainers = [ maintainers.mdarocha ];
>      platforms = platforms.linux;
>    };

can you also remove `with lib;` statement? see #208242

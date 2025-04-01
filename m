From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Tue, 01 Apr 2025 15:24:44 +0000
Message-ID: <257489.rc2023092467@nixpkgs.nixlore.dev>
In-Reply-To: <257489.rc2020221970@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.rc2020221970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r2023092467
X-GitHub-Login: mdarocha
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

fixed

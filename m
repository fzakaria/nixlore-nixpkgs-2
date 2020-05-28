From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 20.0.2 -> 20.0.7
Date: Thu, 28 May 2020 12:08:46 +0000
Message-ID: <89105.rc431786418@nixpkgs.nixlore.dev>
In-Reply-To: <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
References: <89105@nixpkgs.nixlore.dev> <89105.patch.2bde87923edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89105#discussion_r431786418
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -215,6 +217,6 @@ stdenv.mkDerivation {
>      changelog = "https://www.mesa3d.org/relnotes/${version}.html";
>      license = licenses.mit; # X11 variant, in most files
>      platforms = platforms.mesaPlatforms;
> -    maintainers = with maintainers; [ vcunat ];
> +    maintainers = with maintainers; [ primeos vcunat ]; # Help is welcome :)

I noticed that we currently lack time for this package and I'd like to help, but I also lack time to update mesa after every stable release (i.e. approx. every two weeks, see first review comment).

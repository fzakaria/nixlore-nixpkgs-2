From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Fri, 07 May 2021 14:10:39 +0000
Message-ID: <121780.rc628241438@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.07773b36daad@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.07773b36daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r628241438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -118,6 +118,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://fontconfig.org/";
>      license = licenses.bsd2; # custom but very bsd-like
>      platforms = platforms.all;
> -    maintainers = [ maintainers.vcunat ];
> +    maintainers = [ ];

@jtojnar: perhaps the `freedesktop` team?

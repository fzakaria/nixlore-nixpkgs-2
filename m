From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 06:04:05 +0000
Message-ID: <215699.rc1103538007@nixpkgs.nixlore.dev>
In-Reply-To: <215699.rc1103177112@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev> <215699.rc1103177112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#discussion_r1103538007
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18667,7 +18667,8 @@ with pkgs;
>    texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
>    texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
>    texinfo6 = callPackage ../development/tools/misc/texinfo/6.8.nix { };
> -  texinfo = texinfo6;
> +  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
> +  texinfo = texinfo7;

✅ I was uncertain about it, but it does make sense.

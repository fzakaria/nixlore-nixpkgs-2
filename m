From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 19.07.1 -> 21.03
Date: Mon, 15 Mar 2021 12:48:45 +0000
Message-ID: <116395.rc594305188@nixpkgs.nixlore.dev>
In-Reply-To: <116395.patch.578ad6809d83@nixpkgs.nixlore.dev>
References: <116395@nixpkgs.nixlore.dev> <116395.patch.578ad6809d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116395#discussion_r594305188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -1,31 +1,52 @@
> [...]
> +  ];
>  
>    meta = with lib; {
>      description = "CAD program for creating virtual LEGO models";
>      homepage = "https://www.leocad.org/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;
>      platforms = platforms.linux;

It would be nice if you could add yourself as a maintainer.

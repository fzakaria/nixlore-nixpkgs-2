From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Fri, 24 Mar 2023 21:49:14 +0000
Message-ID: <222580.rc1148087619@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1147886949@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1147886949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1148087619
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39633,4 +39633,6 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +
> +  zf = callPackage ../tools/misc/zf { };

I have no clue how you want me to sort this... please give more precise feedback. The whole file is all sorts of not sorted so I figured might as well just append to the end. Also considering hopefully https://github.com/NixOS/rfcs/pull/140 will land I didn't put too much effort into trying to find a sweet spot for it.

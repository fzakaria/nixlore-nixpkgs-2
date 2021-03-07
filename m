From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 07 Mar 2021 16:57:42 +0000
Message-ID: <114879.rc589058048@nixpkgs.nixlore.dev>
In-Reply-To: <114879.rc585850337@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.rc585850337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r589058048
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -68,14 +74,15 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=false"
>    ];
>  
> -  doCheck = true;
> +  doCheck = false;

@Pacman99 as far as I understand gsettings schemas are searched for in `XDG_DATA_DIRS`, maybe setting that will help.

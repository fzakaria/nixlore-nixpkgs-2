From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Mon, 08 Mar 2021 02:30:01 +0000
Message-ID: <114879.rc589135893@nixpkgs.nixlore.dev>
In-Reply-To: <114879.rc585850337@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.rc585850337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r589135893
X-GitHub-Login: Pacman99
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

I tried that, but it doesn't get forwarded by xvfb-run. Or maybe I'm doing something wrong.

From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 02:32:17 +0000
Message-ID: <114879.rc593830347@nixpkgs.nixlore.dev>
In-Reply-To: <114879.rc585850337@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev> <114879.rc585850337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#discussion_r593830347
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

Yeah I was just reading the errors wrong, setting `XDG_DATA_DIRS` to folks gsettings-schema fixed the issue.

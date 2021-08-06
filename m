From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:41:25 +0000
Message-ID: <132856.rc683986026@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.730fdc4a4b6f@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.730fdc4a4b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683986026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haunt/default.nix b/pkgs/applications/misc/haunt/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      guile-reader
>    ];
>  
> -  doCheck = true;
> +  doCheck = false; # Tests are failing

How? Why?

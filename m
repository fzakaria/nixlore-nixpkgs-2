From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.libieee1284: fix build
Date: Tue, 09 Nov 2021 22:42:35 +0000
Message-ID: <145264.rc746103613@nixpkgs.nixlore.dev>
In-Reply-To: <145264.patch.6fd0967a0d04@nixpkgs.nixlore.dev>
References: <145264@nixpkgs.nixlore.dev> <145264.patch.6fd0967a0d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145264#discussion_r746103613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libieee1284/default.nix b/pkgs/development/libraries/libieee1284/default.nix
> @@ -24,7 +34,7 @@ stdenv.mkDerivation rec {
>      "--without-python"
>    ];
>  
> -  preConfigure = ''
> +  prePatch = ''

Should this be postPatch?

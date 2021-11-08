From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagutil: fix build
Date: Mon, 08 Nov 2021 11:04:32 +0000
Message-ID: <144765.rc744618277@nixpkgs.nixlore.dev>
In-Reply-To: <144765.rc744602431@nixpkgs.nixlore.dev>
References: <144765@nixpkgs.nixlore.dev> <144765.rc744602431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144765#discussion_r744618277
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tagutil/default.nix b/pkgs/applications/audio/tagutil/default.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> +  prePatch = ''

ok

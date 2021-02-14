From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 22:21:12 +0000
Message-ID: <113151.rc575873570@nixpkgs.nixlore.dev>
In-Reply-To: <113151.rc575866027@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.rc575866027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r575873570
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -11,7 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1ss0rnfsx8gvqjxaji4mvbhf9xyih4cadmgadbwwv8mnx1xvjh4x";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config hwdata ];

Oh, I see! Thank you for pointing that out, didn't know that. Fixed in the new force-push.

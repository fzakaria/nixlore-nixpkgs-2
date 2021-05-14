From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: Add <string> include
Date: Fri, 14 May 2021 11:26:18 +0000
Message-ID: <122915.rc632463941@nixpkgs.nixlore.dev>
In-Reply-To: <122915.patch.7b1fad07a5b3@nixpkgs.nixlore.dev>
References: <122915@nixpkgs.nixlore.dev> <122915.patch.7b1fad07a5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122915#discussion_r632463941
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -16,6 +19,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ desktop-file-utils pkg-config ];
>    buildInputs = [ libpng SDL freetype zlib ];
>  
> +  patches = [ ./string.patch ];

Is possible to use fetchpatch to fetch the upstream commit fixing this? nixpkgs prefers fetching patches to adding them inline.

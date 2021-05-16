From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: Add <string> include
Date: Sun, 16 May 2021 08:53:09 +0000
Message-ID: <122915.rc633063972@nixpkgs.nixlore.dev>
In-Reply-To: <122915.rc632463941@nixpkgs.nixlore.dev>
References: <122915@nixpkgs.nixlore.dev> <122915.rc632463941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122915#discussion_r633063972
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

Note: if you use edits, we don't get notifications from github. Please reply instead.

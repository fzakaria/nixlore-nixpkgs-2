From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvs: bump version to latest release and fix build
Date: Tue, 29 Dec 2020 23:39:36 +0000
Message-ID: <98134.rc549888216@nixpkgs.nixlore.dev>
In-Reply-To: <98134.patch.83277153c151@nixpkgs.nixlore.dev>
References: <98134@nixpkgs.nixlore.dev> <98134.patch.83277153c151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98134#discussion_r549888216
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
> @@ -57,8 +56,7 @@ stdenv.mkDerivation {
>      homepage = "http://cdcseacave.github.io/openMVS/";
>      license = licenses.agpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ mdaiter ];
> +    maintainers = with maintainers; [ mdaiter timput ];
>      # 20190414-174115: CMake cannot find CGAL which is passed as build input

Is the comment still relevant if this is not broken anymore?

Also, I can verify that this builds (which I did), but I don't really know what this does, so I can't really test it.

Seeing as you're adding yourself as maintainer, I'd trust you that this actually does what it's supposed to.

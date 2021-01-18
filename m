From: "TimPut" <TimPut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvs: bump version to latest release and fix build
Date: Mon, 18 Jan 2021 17:00:37 +0000
Message-ID: <98134.rc559700506@nixpkgs.nixlore.dev>
In-Reply-To: <98134.rc549888216@nixpkgs.nixlore.dev>
References: <98134@nixpkgs.nixlore.dev> <98134.rc549888216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98134#discussion_r559700506
X-GitHub-Login: TimPut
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

You are correct about that comment, I've removed it now.

I've also changed the commit message to better align with CONTRIBUTING.md

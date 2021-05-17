From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: init at 2.3.13
Date: Mon, 17 May 2021 16:19:04 +0000
Message-ID: <122754.rc633674678@nixpkgs.nixlore.dev>
In-Reply-To: <122754.rc631409512@nixpkgs.nixlore.dev>
References: <122754@nixpkgs.nixlore.dev> <122754.rc631409512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122754#discussion_r633674678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, qttools, opencv4, procps, eigen, libXdmcp, libevdev, wineFull, fetchzip
> +, makeDesktopItem, fetchurl, copyDesktopItems }:
> +
> +let
> +  version = "2.3.13";
> +
> +  aruco =
> +    import ./aruco.nix { inherit lib stdenv cmake fetchFromGitHub opencv4; };

If you don't list the attributes all required should be used IIRC.

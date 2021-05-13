From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: init at 2.3.13
Date: Thu, 13 May 2021 13:25:07 +0000
Message-ID: <122754.rc631807185@nixpkgs.nixlore.dev>
In-Reply-To: <122754.rc631409512@nixpkgs.nixlore.dev>
References: <122754@nixpkgs.nixlore.dev> <122754.rc631409512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122754#discussion_r631807185
X-GitHub-Login: zaninime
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

Happy to apply the remaining suggestions, but I don't understand how this one can work. Could you please clarify?

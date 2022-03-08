From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: 2.2.1 -> 2.4.1
Date: Tue, 08 Mar 2022 17:14:45 +0000
Message-ID: <163337.rc821888054@nixpkgs.nixlore.dev>
In-Reply-To: <163337.patch.1ad945f64541@nixpkgs.nixlore.dev>
References: <163337@nixpkgs.nixlore.dev> <163337.patch.1ad945f64541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163337#discussion_r821888054
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -10,24 +10,15 @@ let
>    };
>  in stdenv.mkDerivation rec {
>    pname = "libbladeRF";
> -  version = "2.2.1";
> +  version = "2.4.1";

Is the `no-OS` (top of the file) version still okay, or does that also require a version bump?

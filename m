From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spirv-tools: 2020.2 -> 2021.3
Date: Sun, 31 Oct 2021 16:07:41 +0000
Message-ID: <143786.rc739843748@nixpkgs.nixlore.dev>
In-Reply-To: <143786.patch.e0e573fc8cd4@nixpkgs.nixlore.dev>
References: <143786@nixpkgs.nixlore.dev> <143786.patch.e0e573fc8cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143786#discussion_r739843748
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spirv-headers";
> -  version = "1.5.3";
> +  version = "unstable-2021-08-11";

(makes me long for the time when NixOS/RFCs#107 is finalised, but it seems to be a package only used for one rev-dependency and almost never installed directly)

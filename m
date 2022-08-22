From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.4.0 -> 2.5.0
Date: Mon, 22 Aug 2022 06:26:54 +0000
Message-ID: <187808.rc951054911@nixpkgs.nixlore.dev>
In-Reply-To: <187808.patch.34dbaede64a0@nixpkgs.nixlore.dev>
References: <187808@nixpkgs.nixlore.dev> <187808.patch.34dbaede64a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187808#discussion_r951054911
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
> @@ -23,7 +21,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "openjpeg";
> -  version = "2.4.0"; # don't forget to change passthru.incDir
> +  version = "2.5.0";
>  
>    src = fetchFromGitHub {

please update sha256

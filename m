From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Sat, 19 Mar 2022 06:37:14 +0000
Message-ID: <157178.rc830448080@nixpkgs.nixlore.dev>
In-Reply-To: <157178.patch.bafc9b9ff83d@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev> <157178.patch.bafc9b9ff83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#discussion_r830448080
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belcard/default.nix b/pkgs/development/libraries/belcard/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "belcard";
> -  version = "5.0.55";
> +  version = "5.0.66";

Shouldn't there be a mtching hash bump?

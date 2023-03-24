From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.simpleitk: init at 2.2.1
Date: Fri, 24 Mar 2023 17:41:17 +0000
Message-ID: <222582.rc1147890924@nixpkgs.nixlore.dev>
In-Reply-To: <222582.patch.9e182deb290b@nixpkgs.nixlore.dev>
References: <222582@nixpkgs.nixlore.dev> <222582.patch.9e182deb290b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222582#discussion_r1147890924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
> @@ -4,12 +4,10 @@ stdenv.mkDerivation rec {
>    pname = "simpleitk";
>    version = "2.2.1";
>  
> -  outputs = [ "out" "dev" ];
> -

This means more likely the cake file is wrong

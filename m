From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemon-colorscrips-mac: fix version name
Date: Tue, 24 Jan 2023 15:00:05 +0000
Message-ID: <212437.rc1085448343@nixpkgs.nixlore.dev>
In-Reply-To: <212437.patch.cda9a804aae6@nixpkgs.nixlore.dev>
References: <212437@nixpkgs.nixlore.dev> <212437.patch.cda9a804aae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212437#discussion_r1085448343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pokemon-colorscripts-mac/default.nix b/pkgs/applications/misc/pokemon-colorscripts-mac/default.nix
> @@ -6,7 +6,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pokemon-colorscripts-mac";
> -  version = "stable=2021-08-10";
> +  version = "stable-2021-08-10";

There is a convention that everything without a git tag get prefixed with untable, no matter if the software is actually unstable or stable.

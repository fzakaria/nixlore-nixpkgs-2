From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Tue, 02 Mar 2021 13:04:38 +0000
Message-ID: <114456.rc585546677@nixpkgs.nixlore.dev>
In-Reply-To: <114456.patch.98469f2c55c9@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev> <114456.patch.98469f2c55c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#discussion_r585546677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
> @@ -1,17 +1,17 @@
> -{ lib, fetchFromGitHub, elk7Version, buildGoPackage, libpcap, systemd }:
> +{ lib, fetchFromGitHub, elk7Version, buildGoModule, libpcap, systemd }:
>  
> -let beat = package : extraArgs : buildGoPackage (rec {
> +let beat = package : extraArgs : buildGoModule (rec {
>        name = "${package}-${version}";

That could be converted to pname + version.

From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snap7: init at 1.4.2
Date: Sat, 11 Jul 2020 19:44:48 +0000
Message-ID: <92880.rc453227979@nixpkgs.nixlore.dev>
In-Reply-To: <92880.patch.0e0ad1a7a223@nixpkgs.nixlore.dev>
References: <92880@nixpkgs.nixlore.dev> <92880.patch.0e0ad1a7a223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92880#discussion_r453227979
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snap7/default.nix b/pkgs/development/libraries/snap7/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "snap7";
> +  version = "1.4.0";

there is a 1.4.2 version available when clicking "download" on the homepage. (on sourceforge)

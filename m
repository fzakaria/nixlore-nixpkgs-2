From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: switch to fetchFromGitHub
Date: Tue, 04 Jan 2022 21:15:42 +0000
Message-ID: <153482.rc778393488@nixpkgs.nixlore.dev>
In-Reply-To: <153482.patch.dc2909ec58ee@nixpkgs.nixlore.dev>
References: <153482@nixpkgs.nixlore.dev> <153482.patch.dc2909ec58ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153482#discussion_r778393488
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcangjie/default.nix b/pkgs/development/libraries/libcangjie/default.nix
> @@ -1,13 +1,15 @@
> [...]
>    pname = "libcangjie";
>    version = "1.4_rev_${rev}";
>    rev = "a73c1d8783f7b6526fd9b2cc44a669ffa5518d3d";
>  
> -  src = fetchurl {
> -    url = "https://github.com/Cangjians/libcangjie/archive/${rev}.tar.gz";
> -    sha256 = "0i5svvcx099fc9hh5dvr3gpb1041v6vn5fnylxy82zjy239114lg";
> +  src = fetchFromGitHub {

project moved to https://gitlab.freedesktop.org/cangjie/libcangjie

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libthai: Fix cross & make multi output
Date: Tue, 16 Feb 2021 23:29:39 +0000
Message-ID: <113332.rc577211646@nixpkgs.nixlore.dev>
In-Reply-To: <113332.rc577160903@nixpkgs.nixlore.dev>
References: <113332@nixpkgs.nixlore.dev> <113332.rc577160903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113332#discussion_r577211646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -7,6 +7,8 @@ stdenv.mkDerivation rec {
>    pname = "libdatrie";
>    version = "2019-12-20";
>  
> +  outputs = [ "bin" "out" "lib" "dev" ];

There a few in nixpkgs already https://search.nix.gsc.io/?q=outputs%20%3D%20%5C%5B%20%22bin%22%20%22out%22&i=nope&files=&repos=

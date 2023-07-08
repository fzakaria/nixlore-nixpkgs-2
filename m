From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: v35 -> v39
Date: Sat, 08 Jul 2023 06:18:32 +0000
Message-ID: <242131.rc1257078367@nixpkgs.nixlore.dev>
In-Reply-To: <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
References: <242131@nixpkgs.nixlore.dev> <242131.patch.bf9706450b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242131#discussion_r1257078367
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -1,76 +1,104 @@
> [...]
>      lib.optional withManual ps.sphinx
>      ++ lib.optionals pythonSupport (with ps;[ pybindgen pygccxml ])
>    );
>  in
>  stdenv.mkDerivation rec {
>    pname = "ns-3";
> -  version = "35";
> +  version = "38";

The latest version as of today of ns-3 is the 39 version.

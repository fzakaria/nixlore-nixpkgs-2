From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libthai: Fix cross & make multi output
Date: Tue, 16 Feb 2021 21:48:15 +0000
Message-ID: <113332.rc577160903@nixpkgs.nixlore.dev>
In-Reply-To: <113332.patch.6f3941b20e95@nixpkgs.nixlore.dev>
References: <113332@nixpkgs.nixlore.dev> <113332.patch.6f3941b20e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113332#discussion_r577160903
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -7,6 +7,8 @@ stdenv.mkDerivation rec {
>    pname = "libdatrie";
>    version = "2019-12-20";
>  
> +  outputs = [ "bin" "out" "lib" "dev" ];

Hmm I've never seen bin, out, and lib, before. Is out for `share`?

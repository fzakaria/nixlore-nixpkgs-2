From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cim: init at 5.1
Date: Sat, 11 Feb 2023 11:44:18 +0000
Message-ID: <211814.rc1103613483@nixpkgs.nixlore.dev>
In-Reply-To: <211814.patch.9b3774cc90f4@nixpkgs.nixlore.dev>
References: <211814@nixpkgs.nixlore.dev> <211814.patch.9b3774cc90f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211814#discussion_r1103613483
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-cim/default.nix b/pkgs/development/compilers/gnu-cim/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnu-cim";
> +  version = "5.1";
> +
> +  outputs = ["out" "lib" "man" "info"];
> +
> +  src = fetchzip {

Or fetchurl? Saves a bit of storage space (at the cost of a longer unpackPhase).

From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 22:27:57 +0000
Message-ID: <171656.rc866359153@nixpkgs.nixlore.dev>
In-Reply-To: <171656.rc866344777@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.rc866344777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866359153
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -52,6 +54,21 @@ stdenv.mkDerivation rec {
>    # https://github.com/intel/intel-graphics-compiler/issues/98
>    doCheck = false;
>  
> +  patchPhase = ''

Done in a follow-up.

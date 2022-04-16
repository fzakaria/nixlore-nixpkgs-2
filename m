From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Sat, 16 Apr 2022 05:59:20 +0000
Message-ID: <168755.rc851591010@nixpkgs.nixlore.dev>
In-Reply-To: <168755.rc851413274@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.rc851413274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851591010
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,8 +1,11 @@
>  { stdenv
>  , lib
> -, cudatoolkit
> +, cudatoolkit ? null
> +, libcublas ? null
> +, zlib ? null

Interesting, I thought ldd showed all was good before.

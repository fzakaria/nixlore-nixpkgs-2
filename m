From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsearpc: build python3 package
Date: Tue, 13 Apr 2021 21:20:58 +0000
Message-ID: <119366.rc612784596@nixpkgs.nixlore.dev>
In-Reply-To: <119366.patch.0adaf8e09c09@nixpkgs.nixlore.dev>
References: <119366@nixpkgs.nixlore.dev> <119366.patch.0adaf8e09c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119366#discussion_r612784596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
> @@ -11,19 +12,15 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "https://github.com/haiwen/libsearpc";
> -    description = "A simple and easy-to-use C language RPC framework (including both server side & client side) based on GObject System";
> +    description =
> +      "A simple and easy-to-use C language RPC framework (including both server side & client side) based on GObject System";
>      license = licenses.lgpl3;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ ];

Maybe you want to add yourself as a maintainer?

From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sun, 05 Mar 2023 13:08:24 +0000
Message-ID: <219400.rc1125663651@nixpkgs.nixlore.dev>
In-Reply-To: <219400.rc1125651080@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev> <219400.rc1125651080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#discussion_r1125663651
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -74,6 +74,9 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # https://github.com/NixOS/nixpkgs/issues/219466

added

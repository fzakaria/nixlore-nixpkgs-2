From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] srb2, srb2kart: refactor
Date: Sun, 21 Aug 2022 03:12:35 +0000
Message-ID: <187320.rc950779833@nixpkgs.nixlore.dev>
In-Reply-To: <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev> <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320#discussion_r950779833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -54,40 +101,46 @@ in stdenv.mkDerivation rec {
>      SDL2
>      SDL2_mixer
>      zlib
> +    makeWrapper

makeWrapper goes into nativeBuildInputs

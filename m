From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.10 -> 2.2.11
Date: Mon, 03 Jul 2023 20:11:10 +0000
Message-ID: <233085.rc1251250399@nixpkgs.nixlore.dev>
In-Reply-To: <233085.rc1251195661@nixpkgs.nixlore.dev>
References: <233085@nixpkgs.nixlore.dev> <233085.rc1251195661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233085#discussion_r1251250399
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -56,38 +47,69 @@ in stdenv.mkDerivation rec {
> [...]
> +
> +    nativeBuildInputs = [
> +      unzip
> +    ];
> +
> +    src = fetchurl {
> +      url = "https://github.com/STJr/SRB2/releases/download/SRB2_release_${finalAttrs.version}/SRB2-v${lib.replaceStrings ["."] [""] finalAttrs.version}-Full.zip";
> +      sha256 = "sha256-KsJIkCczD/HyIwEy5dI3zsHbWFCMBaCoCHizfupFoWM=";

Changed

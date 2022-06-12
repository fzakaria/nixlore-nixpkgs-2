From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix staging build for `gst_all_1.gst-plugins-bad`
Date: Sun, 12 Jun 2022 07:56:26 +0000
Message-ID: <177374.rc895128258@nixpkgs.nixlore.dev>
In-Reply-To: <177374.rc895127833@nixpkgs.nixlore.dev>
References: <177374@nixpkgs.nixlore.dev> <177374.rc895127833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177374#discussion_r895128258
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -19,10 +19,8 @@ stdenv.mkDerivation rec {
>      yasm perl cmake pkg-config python3
>    ];
>  
> -  buildInputs = lib.optionals enableButteraugli [
> -    libjxl
> -    libhwy

good catch

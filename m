From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Tue, 21 Feb 2023 16:22:47 +0000
Message-ID: <217424.rc1113294757@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.c068047330d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1113294757
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -13,13 +13,13 @@ assert withGtk3 -> gtk3 != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "carla";
> -  version = "2.5.1";
> +  version = "unstable-2023-02-12";

Did https://github.com/falkTX/Carla/releases/tag/v2.5.3 not work?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Thu, 13 Jul 2023 20:43:47 +0000
Message-ID: <243298.rc1263037200@nixpkgs.nixlore.dev>
In-Reply-To: <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1263037200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchurl, undmg }:
>  
>  let
> -  versionComponents = [ "4" "0" "1" ];
> +  versionComponents = [ "4" "1" "0" ];

Why is this not derived from version?

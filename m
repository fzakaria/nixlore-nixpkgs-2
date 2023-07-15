From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sat, 15 Jul 2023 08:16:53 +0000
Message-ID: <243298.rc1264358678@nixpkgs.nixlore.dev>
In-Reply-To: <243298.rc1263037200@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.rc1263037200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1264358678
X-GitHub-Login: doronbehar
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

> Why is this not derived from version?

Good question! I wasn't the one who wrote these expressions in the 1st place. Maybe the darwin expression is not needed anymore... I'll try to test this via ofborg a bit.

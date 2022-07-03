From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.1 -> 3.6.2.548020600 on darwin
Date: Sun, 03 Jul 2022 13:38:26 +0000
Message-ID: <179977.rc912488907@nixpkgs.nixlore.dev>
In-Reply-To: <179977.patch.da266307f79e@nixpkgs.nixlore.dev>
References: <179977@nixpkgs.nixlore.dev> <179977.patch.da266307f79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179977#discussion_r912488907
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Music notation and composition software";
>      homepage = "https://musescore.org/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl3;

Please clarify if `gpl3Only` or `gpl3Plus`, `gpl2` and `gpl3` are deprecated.
https://github.com/NixOS/nixpkgs/commit/9d5bd8b835ddd62db5857b86fcda5af00c237bfa

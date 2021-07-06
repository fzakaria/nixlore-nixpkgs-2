From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 06 Jul 2021 22:38:09 +0000
Message-ID: <126411.rc664920529@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.9e9782a9c064@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.9e9782a9c064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664920529
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -2,10 +2,11 @@
>  , AudioUnit, AudioToolbox, CoreAudio, CoreServices, Carbon }:
>  
>  stdenv.mkDerivation {
> -  name = "portaudio-190600-20161030";
> +  pname = "portaudio";
> +  version = "190600-20210406";

The version should be `190700_20210406` (see the original `src.url` below), not `190600-20210406` which does not even exist.

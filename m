From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 06 Jul 2021 22:41:18 +0000
Message-ID: <126411.rc664921758@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc664920529@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc664920529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664921758
X-GitHub-Login: toonn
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

Yes, thank you. Sandro caught it a couple minutes ago : )

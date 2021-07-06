From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 06 Jul 2021 22:33:04 +0000
Message-ID: <126411.rc664918556@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc664901365@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc664901365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664918556
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -5,8 +5,8 @@ stdenv.mkDerivation {
>    name = "portaudio-190600-20161030";
>  
>    src = fetchurl {
> -    url = "http://www.portaudio.com/archives/pa_stable_v190600_20161030.tgz";
> -    sha256 = "04qmin6nj144b8qb9kkd9a52xfvm0qdgm8bg8jbl7s3frmyiv8pm";
> +    url = "http://files.portaudio.com/archives/pa_stable_v190700_20210406.tgz";

Thanks for spotting the incorrect version!

From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: add build options
Date: Thu, 25 Nov 2021 01:24:01 +0000
Message-ID: <147190.rc756510864@nixpkgs.nixlore.dev>
In-Reply-To: <147190.patch.a51426cefb0f@nixpkgs.nixlore.dev>
References: <147190@nixpkgs.nixlore.dev> <147190.patch.a51426cefb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147190#discussion_r756510864
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -33,34 +34,39 @@ stdenv.mkDerivation {
> [...]
> +  ++ lib.optionals enableFdk [ fdk_aac ];
>  
>    cmakeFlags = [
>      "-DUSE_SYSTEM_BOOST=ON"
> -    "-DUSE_DISCORD_PRESENCE=ON"
> -  ] ++ lib.optionals aacHleDecoding [
> -    "-DENABLE_FFMPEG_AUDIO_DECODER=ON"
> -    "-DCITRA_USE_BUNDLED_FFMPEG=OFF"

Why was this line removed?

Edit: Oops, it appears i cannot read

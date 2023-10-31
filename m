From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 14:54:24 +0000
Message-ID: <242359.rc1377722736@nixpkgs.nixlore.dev>
In-Reply-To: <242359.rc1377406157@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev> <242359.rc1377406157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#discussion_r1377722736
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +481,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withVorbis "libvorbis")
>      (enableFeature withVmaf "libvmaf")
>      (enableFeature withVpx "libvpx")
> +    (optionalString withVpl "--enable-libvpl")

Oops yes of course!

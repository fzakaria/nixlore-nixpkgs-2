From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.libopenshot-audio: unbreak on aarch64-darwin
Date: Wed, 28 Dec 2022 13:41:49 +0000
Message-ID: <207950.rc1058357030@nixpkgs.nixlore.dev>
In-Reply-To: <207950.rc1057841152@nixpkgs.nixlore.dev>
References: <207950@nixpkgs.nixlore.dev> <207950.rc1057841152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207950#discussion_r1058357030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
> @@ -28,6 +28,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-XtwTZsj/L/sw/28E7Qr5UyghGlBFFXvbmZLGXBB8vg0=";
>    };
>  
> +  # https://github.com/OpenShot/libopenshot-audio/issues/112

I believe https://forum.juce.com/t/juce-and-macos-11-arm/40285/24 gives a better description. Should I leave this link as is?

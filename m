From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Sun, 06 Feb 2022 19:06:55 +0000
Message-ID: <158280.rc800220747@nixpkgs.nixlore.dev>
In-Reply-To: <158280.patch.ae0fabab9981@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev> <158280.patch.ae0fabab9981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#discussion_r800220747
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -127,7 +127,7 @@ stdenv.mkDerivation rec {
>      ldacbt
>      libass
>      libkate
> -    webrtc-audio-processing # webrtc
> +    webrtc-audio-processing_1 # webrtc

We also need to re-enable `isac` plug-in.

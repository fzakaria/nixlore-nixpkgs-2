From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sat, 25 Feb 2023 12:58:00 +0000
Message-ID: <217424.rc1117922084@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117651913@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117651913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117922084
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -122,36 +139,50 @@ stdenv.mkDerivation rec {
>      rtaudio
>      rtmidi
>      rubberband
> +    sassc

no I think this is about why it is in `buildInputs` and not in `nativeBuildInputs`

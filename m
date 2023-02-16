From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Thu, 16 Feb 2023 19:57:42 +0000
Message-ID: <197979.rc1108962772@nixpkgs.nixlore.dev>
In-Reply-To: <197979@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1108962772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -86,6 +86,7 @@
>  , libogg ? null # Ogg container used by vorbis & theora
>  , libopenmpt ? null # Tracked music files decoder
>  , libopus ? null # Opus de/encoder
> +, libplacebo ? null # libplacebo video processing library

Please do not add new variants of inputs that use null to be disabled.

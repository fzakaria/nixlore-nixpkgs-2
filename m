From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r128gain: 1.0.1 -> 1.0.3
Date: Thu, 01 Oct 2020 16:55:24 +0000
Message-ID: <99199.rc498387929@nixpkgs.nixlore.dev>
In-Reply-To: <99199.rc498335514@nixpkgs.nixlore.dev>
References: <99199@nixpkgs.nixlore.dev> <99199.rc498335514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99199#discussion_r498387929
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/r128gain/ffmpeg-location.patch b/pkgs/applications/audio/r128gain/ffmpeg-location.patch
> @@ -14,7 +12,7 @@ index 53fc3ef..f144e15 100755
>  @@ -156,7 +156,7 @@ def get_r128_loudness(audio_filepaths, *, calc_peak=True, enable_ffmpeg_threadin
>                                        os.devnull,
>                                        **additional_ffmpeg_args,
> -                                      f="null"),
> +                                      f="null").global_args("-hide_banner", "-nostats"),

That's just the patch context, that line was changed upstream and I had to update it so the patch applied again.

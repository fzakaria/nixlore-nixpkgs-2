From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.2 -> 6.3
Date: Thu, 05 Nov 2020 19:36:36 +0000
Message-ID: <99721.rc518316517@nixpkgs.nixlore.dev>
In-Reply-To: <99721.rc517976520@nixpkgs.nixlore.dev>
References: <99721@nixpkgs.nixlore.dev> <99721.rc517976520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99721#discussion_r518316517
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -12,17 +12,17 @@
>  , fftw
>  , fftwSinglePrec
>  , flac
> -, fluidsynth
> +# , fluidsynth

I removed them entirely, as they are unneeded.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.2 -> 6.3
Date: Thu, 05 Nov 2020 11:21:14 +0000
Message-ID: <99721.rc517976520@nixpkgs.nixlore.dev>
In-Reply-To: <99721.patch.9c237eb7ab81@nixpkgs.nixlore.dev>
References: <99721@nixpkgs.nixlore.dev> <99721.patch.9c237eb7ab81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99721#discussion_r517976520
X-GitHub-Login: roberth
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

Please add a comment explaining when these should be added back in or remove entirely.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2021-11-09
Date: Wed, 24 Nov 2021 23:38:23 +0000
Message-ID: <146915.rc756482202@nixpkgs.nixlore.dev>
In-Reply-To: <146915.patch.f567ff4440b5@nixpkgs.nixlore.dev>
References: <146915@nixpkgs.nixlore.dev> <146915.patch.f567ff4440b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146915#discussion_r756482202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -1,10 +1,18 @@
> [...]
> +, flac ? null
> +, soxSupport ? true
> +, sox ? null
> +, vorbisSupport ? true
> +, vorbis-tools ? null
>  }:
>  
>  assert mp3Support -> lame != null;

Those can be removed.

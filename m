From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfrotz: init at 2.52
Date: Thu, 06 Aug 2020 19:14:13 +0000
Message-ID: <94463.rc466630173@nixpkgs.nixlore.dev>
In-Reply-To: <94463.rc466615254@nixpkgs.nixlore.dev>
References: <94463@nixpkgs.nixlore.dev> <94463.rc466615254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94463#discussion_r466630173
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sfrotz/default.nix b/pkgs/games/sfrotz/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libpng
> +    libsamplerate
> +    libsndfile
> +    libvorbis
> +    pkg-config
> +    SDL2
> +    SDL2_mixer
> +    stdenv

This slipped in by mistake while I was rearranging things for readability. Removed.

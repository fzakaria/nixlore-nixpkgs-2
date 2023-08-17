From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.9.0 -> 0.9.1
Date: Thu, 17 Aug 2023 00:36:48 +0000
Message-ID: <249598.rc1296560622@nixpkgs.nixlore.dev>
In-Reply-To: <249598.patch.677f85296c2e@nixpkgs.nixlore.dev>
References: <249598@nixpkgs.nixlore.dev> <249598.patch.677f85296c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249598#discussion_r1296560622
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
> @@ -1,27 +1,41 @@
> [...]
>  
>    buildInputs = [
>      alsa-lib
>      fftw
>      libpulseaudio
>      ncurses
>      iniparser
> +    pkgconf

Should be in `nativeBuildInputs`.

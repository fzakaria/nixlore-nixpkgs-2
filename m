From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro.pcsx2: init at unstable-2021-11-27
Date: Sun, 28 Nov 2021 16:59:28 +0000
Message-ID: <147622.rc757923977@nixpkgs.nixlore.dev>
In-Reply-To: <147622.patch.5c589d83edad@nixpkgs.nixlore.dev>
References: <147622@nixpkgs.nixlore.dev> <147622.patch.5c589d83edad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147622#discussion_r757923977
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -669,6 +673,36 @@ in
> [...]
> +      cmake
> +      gettext
> +      pkg-config
> +      libaio
> +      libGL
> +      libGLU
> +      libpcap
> +      libpng

Shouldn't this be in `buildInputs`, along with a few others?

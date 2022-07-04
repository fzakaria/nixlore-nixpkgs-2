From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Mon, 04 Jul 2022 00:59:38 +0000
Message-ID: <179990.rc912562962@nixpkgs.nixlore.dev>
In-Reply-To: <179990.rc912478331@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.rc912478331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r912562962
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "8.0.0.22062402";
> +    sha256 = "sha256-37Hbs0i5eXMjVaETX7ImJCak0y8XtEHUaRFceA9J39A=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    python cython wrapPython tkinter future six pefile requests
> +    SDL2 libpng ffmpeg freetype glew libGLU libGL fribidi zlib pygame_sdl2 glib

They are used actually. I tried to drop them here, but the build system couldn't find the headers.

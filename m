From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 10:10:09 +0000
Message-ID: <123287.rc642967811@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642112774@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642112774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642967811
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    libXdmcp
> +    harfbuzzFull
> +  ] ++ lib.optionals withFFmpeg [ ffmpeg-full ]
> +    ++ lib.optionals withWayland [ wayland wayland-protocols ]
> +    ++ lib.optionals withEspeak [ espeak-classic ]
> +    ++ lib.optionals withLibmagic [ file ]
> +    ++ lib.optionals withTesseractAndLeptonica [ tesseract leptonica ]
> +    ++ lib.optionals withVNC [ libvncserver ];

I thought it looked neat, but I've split them with one attribute for each line.

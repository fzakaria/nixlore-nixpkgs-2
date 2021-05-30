From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 18:39:28 +0000
Message-ID: <123287.rc642112774@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642112774
X-GitHub-Login: AndersonTorres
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

Why did you merged the lines here? The previous format was better, one attribute per line.

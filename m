From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elektroid: init at 2.5.2
Date: Sat, 29 Apr 2023 10:26:53 +0000
Message-ID: <227964.rc1181037899@nixpkgs.nixlore.dev>
In-Reply-To: <227964.r1406955401@nixpkgs.nixlore.dev>
References: <227964@nixpkgs.nixlore.dev> <227964.r1406955401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227964#discussion_r1181037899
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/elektroid/default.nix b/pkgs/applications/audio/elektroid/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libzip
> +    gtk3
> +    alsa-lib
> +    json-glib
> +    libpulseaudio
> +    libsndfile
> +    libsamplerate
> +  ];

Libs should be added into `buildInputs`.

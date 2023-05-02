From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elektroid: init at 2.5.2
Date: Tue, 02 May 2023 10:32:25 +0000
Message-ID: <227964.rc1182374239@nixpkgs.nixlore.dev>
In-Reply-To: <227964.rc1181037899@nixpkgs.nixlore.dev>
References: <227964@nixpkgs.nixlore.dev> <227964.rc1181037899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227964#discussion_r1182374239
X-GitHub-Login: camelpunch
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

Thanks! I've moved everything but the make-type stuff into `buildInputs`, but since I could run the program before the change I don't know how to assess whether the new lists are correct.

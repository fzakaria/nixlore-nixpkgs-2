From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Sun, 15 Nov 2020 02:33:09 +0000
Message-ID: <103851.rc523653585@nixpkgs.nixlore.dev>
In-Reply-To: <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev> <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#discussion_r523653585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    tensorflow_2
> +    inflect
> +    gdown
> +    pysbd
> +  ];
> +
> +  postInstall = ''
> +    cp -r TTS/server/templates/ $out/${python3.sitePackages}/TTS/server

In future we could even try to fix upstream here and make their build system installing these templates.

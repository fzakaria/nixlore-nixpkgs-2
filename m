From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Sun, 15 Nov 2020 02:50:58 +0000
Message-ID: <103851.rc523669360@nixpkgs.nixlore.dev>
In-Reply-To: <103851.rc523653585@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev> <103851.rc523653585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#discussion_r523669360
X-GitHub-Login: mweinelt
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

Yeah, lots of stuff in their packaging could be improved.

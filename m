From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230314 -> 20230918
Date: Mon, 25 Sep 2023 19:22:12 +0000
Message-ID: <257285.rc1336300062@nixpkgs.nixlore.dev>
In-Reply-To: <257285.rc1336179302@nixpkgs.nixlore.dev>
References: <257285@nixpkgs.nixlore.dev> <257285.rc1336179302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257285#discussion_r1336300062
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -43,12 +42,13 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  buildInputs = [ ffmpeg ];

You're right - it is not! I was confused by the release notes. I'm going to test ffmpeg-headless.

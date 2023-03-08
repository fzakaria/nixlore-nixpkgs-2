From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 12:06:36 +0000
Message-ID: <217532.rc1129327988@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.1b6a8754f1ef@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.1b6a8754f1ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1129327988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stable-ts/default.nix b/pkgs/development/python-modules/stable-ts/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    torchaudio-bin
> +    more-itertools
> +    ffmpeg-python
> +    (openai-whisper.override { torch = torch-bin; })
> +    numpy
> +  ];
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```

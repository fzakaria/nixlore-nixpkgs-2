From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac2all: init at version 5.1
Date: Wed, 18 Jan 2023 22:06:03 +0000
Message-ID: <206026.rc1080608285@nixpkgs.nixlore.dev>
In-Reply-To: <206026.patch.a6b406e5afed@nixpkgs.nixlore.dev>
References: <206026@nixpkgs.nixlore.dev> <206026.patch.a6b406e5afed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206026#discussion_r1080608285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flac2all/default.nix b/pkgs/applications/audio/flac2all/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    lame
> +    # Optional deps
> +    opusTools
> +    vorbis-tools
> +    ffmpeg
> +  ];
> +
> +  # Untested

```suggestion
  # has no tests
```

Can we add a pythonImportsCheck instead?

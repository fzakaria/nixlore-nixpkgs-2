From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: init at 1.0.0
Date: Wed, 23 Mar 2022 02:53:52 +0000
Message-ID: <165351.rc832801922@nixpkgs.nixlore.dev>
In-Reply-To: <165351.r918122901@nixpkgs.nixlore.dev>
References: <165351@nixpkgs.nixlore.dev> <165351.r918122901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165351#discussion_r832801922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-cli.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-cli.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libX11
> +    libXcomposite
> +    glfw
> +    libpulseaudio
> +    ffmpeg
> +  ];
> +
> +  configurePhase = ''

```suggestion
  postPatch = ''
```

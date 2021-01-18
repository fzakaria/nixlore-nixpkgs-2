From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Mon, 18 Jan 2021 12:50:00 +0000
Message-ID: <94067.rc559544472@nixpkgs.nixlore.dev>
In-Reply-To: <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev> <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#discussion_r559544472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fzwoch";
> +    repo = "obs-gstreamer";
> +    rev = "v${version}";
> +    sha256 = "1szfx5p2lb953blzw7prfd0nngjlwv2wn7jmnwvlssc9ci6jl6s8";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```

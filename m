From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Thu, 10 Sep 2020 17:28:47 +0000
Message-ID: <94067.rc486513489@nixpkgs.nixlore.dev>
In-Reply-To: <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev> <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#discussion_r486513489
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = version;
> +    sha256 = "1szfx5p2lb953blzw7prfd0nngjlwv2wn7jmnwvlssc9ci6jl6s8";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ obs-studio gstreamer gst-plugins-base ];
> +
> +  meta = with lib; {

please add a maintainer

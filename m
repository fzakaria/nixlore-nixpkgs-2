From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Fri, 11 Sep 2020 22:23:40 +0000
Message-ID: <94067.rc487316371@nixpkgs.nixlore.dev>
In-Reply-To: <94067.rc486513489@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev> <94067.rc486513489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#discussion_r487316371
X-GitHub-Login: yurkobb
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

I guess I should add myself then

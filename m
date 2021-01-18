From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Mon, 18 Jan 2021 12:50:12 +0000
Message-ID: <94067.rc559544594@nixpkgs.nixlore.dev>
In-Reply-To: <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev> <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#discussion_r559544594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ obs-studio gstreamer gst-plugins-base ];
> +
> +  meta = with lib; {
> +    description = "GStreamer OBS Studio plugin";
> +    homepage = "https://github.com/fzwoch/obs-gstreamer";
> +    license = licenses.gpl2;

Plus or Only?

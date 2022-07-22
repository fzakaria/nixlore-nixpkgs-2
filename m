From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: init at 0.3.1
Date: Fri, 22 Jul 2022 02:50:07 +0000
Message-ID: <181560.rc927245052@nixpkgs.nixlore.dev>
In-Reply-To: <181560.rc926832903@nixpkgs.nixlore.dev>
References: <181560@nixpkgs.nixlore.dev> <181560.rc926832903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181560#discussion_r927245052
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libadwaita-git
> +    zbar
> +    sqlite
> +    pipewire
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    (gst-plugins-bad.override { enableZbar = true; })

I don't know what your meaning.

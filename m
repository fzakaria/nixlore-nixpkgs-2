From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 17:53:36 +0000
Message-ID: <152733.rc777237709@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777212679@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777212679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777237709
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    python3Packages.gst-python
> +    python3Packages.distutils_extra
> +    python3Packages.setuptools
> +    gst_all_1.gst-libav
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-ugly
> +    (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })

Ah, right, sure.

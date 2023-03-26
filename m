From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: init at 0.1.0
Date: Sun, 26 Mar 2023 12:28:42 +0000
Message-ID: <222721.rc1148544701@nixpkgs.nixlore.dev>
In-Reply-To: <222721.patch.2b01458e66af@nixpkgs.nixlore.dev>
References: <222721@nixpkgs.nixlore.dev> <222721.patch.2b01458e66af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222721#discussion_r1148544701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    gtk4
> +    libadwaita
> +    libsecret
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-libav
> +    gst-plugins-base
> +    (gst-plugins-good.override { gtkSupport = true; })

Isn't this the default?

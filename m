From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: init at 0.1.0
Date: Sun, 26 Mar 2023 13:23:01 +0000
Message-ID: <222721.rc1148554103@nixpkgs.nixlore.dev>
In-Reply-To: <222721.rc1148544701@nixpkgs.nixlore.dev>
References: <222721@nixpkgs.nixlore.dev> <222721.rc1148544701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222721#discussion_r1148554103
X-GitHub-Login: NickCao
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

Nope: https://github.com/NixOS/nixpkgs/blob/ca4a734f86c0c64d11d8910c910c31433219c878/pkgs/development/libraries/gstreamer/good/default.nix#L32

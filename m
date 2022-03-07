From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Mon, 07 Mar 2022 09:19:29 +0000
Message-ID: <152733.rc820512816@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc820280024@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc820280024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r820512816
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    gtk3
> +    fdk-aac-encoder
> +    gobject-introspection
> +    gst_all_1.gst-libav
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-ugly
> +    (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })

> > Please move this to top-level.
>
> Top level of what? I'm not sure what you mean.

I think this is OK as it is here.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 17:08:12 +0000
Message-ID: <94055.rc801866628@nixpkgs.nixlore.dev>
In-Reply-To: <94055.rc801742677@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.rc801742677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801866628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,52 +1,82 @@
> [...]
> +    glib
> +    polkit
> +    python3
> +    gobject-introspection
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gtk3
> +    nlohmann_json

yeah it's not needed

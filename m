From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Wed, 07 Jun 2023 22:13:53 +0000
Message-ID: <235481.rc1222236743@nixpkgs.nixlore.dev>
In-Reply-To: <235481.patch.42abe23c1354@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev> <235481.patch.42abe23c1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#discussion_r1222236743
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -11,6 +11,7 @@
>  , orc
>  , gstreamer
>  , gobject-introspection
> +, enableOpencv ? false

This might be a bit too nitpicky, but could you rename this to `opencvSupport` and move it down around where `microdnsSupport` is?

Most of the plugin-based switches use `<plugin>Support` rather than `enable<Plugin>`

Otherwise this looks good for me, thank you!

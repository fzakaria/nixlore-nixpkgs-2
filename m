From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Mon, 15 May 2023 11:54:54 +0000
Message-ID: <225143.rc1193728796@nixpkgs.nixlore.dev>
In-Reply-To: <225143.rc1190433573@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.rc1190433573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1193728796
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -0,0 +1,244 @@
> [...]
> +, yq
> +, moreutils
> +# specify a limited set of plugins to build if not all supported plugins
> +, plugins ? null
> +}:
> +
> +let
> +  # populated from meson_options.txt

No, I did not. I can clarify that in the comment

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Mon, 15 May 2023 15:31:17 +0000
Message-ID: <225143.rc1194010550@nixpkgs.nixlore.dev>
In-Reply-To: <225143.rc1190433415@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.rc1190433415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1194010550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -0,0 +1,244 @@
> [...]
> +, Security
> +, gst-plugins-good
> +, nix-update-script
> +# TODO: required for case-insensitivity hack below
> +, yq
> +, moreutils
> +# specify a limited set of plugins to build if not all supported plugins
> +, plugins ? null

null meaning everything is a bit unexpected to me at least. I would expect empty list and null to mean nothing and it is usually easier if a variable has a stricter type expectancy.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Wed, 10 May 2023 22:04:41 +0000
Message-ID: <225143.rc1190433749@nixpkgs.nixlore.dev>
In-Reply-To: <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev> <225143.patch.25f705da1208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#discussion_r1190433749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -0,0 +1,244 @@
> [...]
> +    hsv = [ ];
> +    png = [ ];
> +    rav1e = [ ];
> +    videofx = [ cairo ];
> +    webp = [ libwebp ];
> +  };
> +
> +  # TODO: we can add aarch64-darwin to conditional when NixOS/nixpkgs#223248 lands

that landed

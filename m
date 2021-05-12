From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 15:42:23 +0000
Message-ID: <122642.rc631160640@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc631043772@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc631043772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631160640
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    ];
> +    preConfigure = ''
> +      patchShebangs build-aux/meson_post_install.py
> +    '';
> +  });
> +
> +in stdenv.mkDerivation {
> +  name = "gnome-inform7";

Changed as suggested.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Sat, 10 Apr 2021 15:07:26 +0000
Message-ID: <119018.rc611055898@nixpkgs.nixlore.dev>
In-Reply-To: <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r611055898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0ff5jh40w942dz7hmgvznmpa9yhr1j4i9qqj5wy6icm2jb9j4pak";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  # Built with CMake flags from https://github.com/ARM-software/astc-encoder/blob/main/Docs/Building.md
> +  # NEEDHELP: set the correct flags for the target architecture (arm etc.)

Probably needs to be something like https://github.com/NixOS/nixpkgs/blob/7248f89da2dab8bca3a9f4f11d0407d0c8e25e89/pkgs/development/libraries/libpostal/default.nix#L18.

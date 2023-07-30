From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.9
Date: Sun, 30 Jul 2023 22:59:38 +0000
Message-ID: <246010.rc1278631301@nixpkgs.nixlore.dev>
In-Reply-To: <246010.rc1278630796@nixpkgs.nixlore.dev>
References: <246010@nixpkgs.nixlore.dev> <246010.rc1278630796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246010#discussion_r1278631301
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-rTY4vQkrcyVRfIHt1qtFpxaC5bmpJ2/C6NVhEDkxef8=";
> +  };
> +
> +  buildInputs = [ bash bc feh ]
> +    ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
> +    ++ lib.optionals x11Support [ xcolor ];
> +
> +  installPhase = ''

Don't forget to squash your commits, there should only be 2 of them.

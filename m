From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 17 Jul 2021 10:52:09 +0000
Message-ID: <130380.rc671671422@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r671671422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/3.36/default.nix b/pkgs/desktops/gnome/core/mutter/3.36/default.nix
> @@ -124,11 +133,34 @@ stdenv.mkDerivation rec {
> [...]
> +          echo "passthru.libdir should contain a directory, “${self.libdir}” is not one."
> +          exit 1
> +        fi
> +        touch $out
> +      '';
> +    };
> +
> +    updateScript = gnome.updateScript {

We probably do not want this updated.

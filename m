From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sat, 27 Mar 2021 20:29:12 +0000
Message-ID: <115368.rc602788740@nixpkgs.nixlore.dev>
In-Reply-To: <115368.patch.27d9353047d1@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev> <115368.patch.27d9353047d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#discussion_r602788740
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/corrosion/default.nix b/pkgs/development/tools/build-managers/corrosion/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "corrosion";
> +    rev = "e6c35c7e55a59c8223577b5abc4d253b4a82898b";
> +    sha256 = "0vq6g3ggnqiln0q8gsr8rr5rrdgpfcgfly79jwcygxrviw37m44d";
> +  };
> +
> +  patches = [
> +    # https://github.com/AndrewGaspar/corrosion/issues/84
> +    ./cmake-install-full-dir.patch

Who wrote this patch? (I assume you did for now.)

Can this be submitted to upstream? Or is it too much of a hacky solution?

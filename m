From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sat, 27 Mar 2021 23:35:05 +0000
Message-ID: <115368.rc602805371@nixpkgs.nixlore.dev>
In-Reply-To: <115368.rc602788740@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev> <115368.rc602788740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#discussion_r602805371
X-GitHub-Login: dotlambda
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

Yes, me.

@AndrewGaspar is still thinking about the best solution: https://github.com/AndrewGaspar/corrosion/issues/84#issuecomment-763209215.

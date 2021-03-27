From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sat, 27 Mar 2021 20:26:55 +0000
Message-ID: <115368.rc602788450@nixpkgs.nixlore.dev>
In-Reply-To: <115368.patch.27d9353047d1@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev> <115368.patch.27d9353047d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#discussion_r602788450
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/corrosion/default.nix b/pkgs/development/tools/build-managers/corrosion/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +
> +  cmakeFlags = [
> +    "-DRust_CARGO=${rustPlatform.rust.cargo}/bin/cargo"
> +    "-DCORROSION_BUILD_TESTS=OFF" # TODO set Rust_CARGO for tests

TODO when?

If this is blocked on something, describe on what this is blocked and what should be done.

Otherwise, fix the TODO or remove the TODO? :)

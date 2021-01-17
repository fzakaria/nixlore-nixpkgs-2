From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-readme: init at 3.2.0
Date: Sun, 17 Jan 2021 08:11:55 +0000
Message-ID: <109591.rc559095059@nixpkgs.nixlore.dev>
In-Reply-To: <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
References: <109591@nixpkgs.nixlore.dev> <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109591#discussion_r559095059
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-readme/default.nix b/pkgs/development/tools/rust/cargo-readme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "cf66017c0120ae198210ebaf58a0be6a78372974";
> +    sha256 = "sha256-/ufHHM13L83M3UYi6mjdhIjgXx7bZgzvR/X02Zsx7Fw=";
> +  };
> +
> +  cargoSha256 = "sha256-QVRl6xCvztWi5zAs3PXYR4saTqO5nTBPIjdlMiMXFTM=";
> +
> +  patches = [
> +    ./unused_return.patch

Could you add a link to the upstream issue if possible please? Will make it easier to track.

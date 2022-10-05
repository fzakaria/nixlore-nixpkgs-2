From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 20:31:24 +0000
Message-ID: <194518.rc988327645@nixpkgs.nixlore.dev>
In-Reply-To: <194518.patch.2e4667552573@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev> <194518.patch.2e4667552573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r988327645
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librist/default.nix b/pkgs/development/libraries/librist/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-EgWEMRiBJGq7ILmRqdL7Ok6/FhZNmYgiYyWHUhTZqCA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    cmake

Are you sure we need both `meson` *and* `cmake` here?

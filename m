From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 12:19:03 +0000
Message-ID: <194518.rc987855532@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r987855532
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librist/default.nix b/pkgs/os-specific/linux/librist/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "nanake";
> +    repo = "librist";
> +    rev = "v${version}";
> +    sha256 = "sha256-EgWEMRiBJGq7ILmRqdL7Ok6/FhZNmYgiYyWHUhTZqCA=";
> +  };
> +
> +  mesonFlags = [
> +    "--default-library=static"

Any reason for adding this flag? It's not obvious to me.

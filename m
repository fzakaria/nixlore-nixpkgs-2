From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Fri, 12 Nov 2021 16:40:35 +0000
Message-ID: <137129.rc748432091@nixpkgs.nixlore.dev>
In-Reply-To: <137129.rc706607776@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.rc706607776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r748432091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    ninja
> +    pkg-config
> +    meson
> +    cpp-gsl
> +    boost

buildInputs is not about runtime dependencies. It is used for cross compiling and I think boost and all other libraries need to go buildInputs.

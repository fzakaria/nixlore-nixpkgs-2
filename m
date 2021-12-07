From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Tue, 07 Dec 2021 21:36:12 +0000
Message-ID: <137129.rc764379854@nixpkgs.nixlore.dev>
In-Reply-To: <137129.rc706607776@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.rc706607776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r764379854
X-GitHub-Login: hexagonal-sun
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

Agreed.  Moved to `buildInputs`.

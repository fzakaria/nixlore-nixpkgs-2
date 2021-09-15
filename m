From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Wed, 15 Sep 2021 17:06:39 +0000
Message-ID: <137129.rc709382553@nixpkgs.nixlore.dev>
In-Reply-To: <137129.rc706840855@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.rc706840855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r709382553
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "sha256:1hany4bn93mac9qyz97r1l858d48zdvvmn3mabzr3441ivqr9j0a";
> +  };
> +
> +  nativeBuildInputs = [
> +    ninja
> +    pkg-config
> +    meson
> +    cpp-gsl

Whoops, missed that.  Should be fixed now!  Thanks!

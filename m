From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snekim: init at 1.2.0
Date: Wed, 21 Dec 2022 19:59:10 +0000
Message-ID: <199681.rc1054793605@nixpkgs.nixlore.dev>
In-Reply-To: <199681.rc1054785576@nixpkgs.nixlore.dev>
References: <199681@nixpkgs.nixlore.dev> <199681.rc1054785576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199681#discussion_r1054793605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snekim/default.nix b/pkgs/games/snekim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "annaaurora";
> +    repo = "snekim";
> +    rev = "v${version}";
> +    sha256 = "sha256-Qgvq4CkGvNppYFpITCCifOHtVQYRQJPEK3rTJXQkTvI=";
> +  };
> +
> +  buildInputs = [

@adamlwgriffiths unless you think the xorg stuff should go into the `raylib` `propagatedBuildInputs`.

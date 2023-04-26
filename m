From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Wed, 26 Apr 2023 21:50:33 +0000
Message-ID: <217060.rc1178432087@nixpkgs.nixlore.dev>
In-Reply-To: <217060.rc1165442380@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.rc1165442380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1178432087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "gabmus";
> +    repo = "syndication-domination";
> +    rev = "75920321062d682437f3fb0319dad227d8b18f6c";
> +    sha256 = "sha256-fOlE9CsNcmGkVBXaqYHxLDWB8voeRp46+dZYIJIwg7o=";
> +  };
> +
> +  # Python 2.x is not supported.
> +  disabled = !isPy3k;

This is not based on the package dependencies, but only on the package itself. Upstream is not using standard python tooling, so I didn't find the right value

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sat, 24 Apr 2021 10:17:43 +0000
Message-ID: <120479.rc619640074@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r644019612@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r644019612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r619640074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    version = "0.2.6";
> +    sha256 = "64028b62b151bc80b047cc1757b27943498416dc4a85f073892a524b4d90ab41";
> +  };
> +
> +  # inputs only needed during build
> +  nativeBuildInputs = [
> +    pkg-config
> +    setuptools

Is that required at runtime?

From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Tue, 18 May 2021 00:34:06 +0000
Message-ID: <122958.rc633951151@nixpkgs.nixlore.dev>
In-Reply-To: <122958.rc632377289@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.rc632377289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r633951151
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace setup.py --replace "['pyscaffold>=3.0a0,<3.1a0'] + " ""
> +    substituteInPlace setup.py --replace "use_pyscaffold=True" ""
> +    substituteInPlace src/bkyml/skeleton.py --replace \
> +        "from bkyml import __version__" \
> +        "__version__ = \"${version}\""
> +  '';
> +
> +  # Don't run tests

Done in f80ee2a4dfeb5997d4e586a8b65eba0bbad02e72 please have a look.

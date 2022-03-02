From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radios: init at 0.1.0
Date: Wed, 02 Mar 2022 16:50:38 +0000
Message-ID: <162419.rc817894624@nixpkgs.nixlore.dev>
In-Reply-To: <162419.rc817432968@nixpkgs.nixlore.dev>
References: <162419@nixpkgs.nixlore.dev> <162419.rc817432968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162419#discussion_r817894624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "python-radios";
> +    rev = "v${version}";
> +    hash = "sha256-3xRtOGY9DYnZN0g95213vWDbO3/XZZ5+s7A9sqNmO/w=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "--cov" ""

Good catch!

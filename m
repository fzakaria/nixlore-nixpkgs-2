From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Fri, 07 Jul 2023 19:17:14 +0000
Message-ID: <209451.rc1256343334@nixpkgs.nixlore.dev>
In-Reply-To: <209451.rc1115163133@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.rc1115163133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1256343334
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix b/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "yuvipanda";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-8sMmHNzmYwOmHYSWoZ4rKb/2lKziFmT6ux+s+chd/Do=";
> +  };
> +
> +  # Add the command-line entrypoint to pyproject.toml
> +  patches = [ ././entrypoint.patch ];

@nialov Heads up that https://github.com/yuvipanda/pre-commit-hook-ensure-sops/pull/11 has been merged.

From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Thu, 23 Feb 2023 07:21:11 +0000
Message-ID: <209451.rc1115309010@nixpkgs.nixlore.dev>
In-Reply-To: <209451.rc1115163133@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.rc1115163133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1115309010
X-GitHub-Login: nialov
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

Made a pull request here: https://github.com/yuvipanda/pre-commit-hook-ensure-sops/pull/11

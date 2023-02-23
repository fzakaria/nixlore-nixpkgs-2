From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Thu, 23 Feb 2023 07:44:12 +0000
Message-ID: <209451.rc1115323842@nixpkgs.nixlore.dev>
In-Reply-To: <209451.rc1115163133@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.rc1115163133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1115323842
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

I have now used `fetchpatch` to remove the patch from the `nixpkgs` repository. Should I explicitly reference my fork with the patch or the `yuvipanda` main repository where the pull request is?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huggle: init at 3.4.10
Date: Sat, 15 Oct 2022 14:14:56 +0000
Message-ID: <194946.rc996312040@nixpkgs.nixlore.dev>
In-Reply-To: <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
References: <194946@nixpkgs.nixlore.dev> <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194946#discussion_r996312040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huggle/default.nix b/pkgs/applications/misc/huggle/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    sha256 = "EMjwSXdWc83ijlZj0HUFXpuJO3GJZTTHX/8ubLKCf+8=";
> +  };
> +  mass-delivery = fetchFromGitHub {
> +    owner = "huggle";
> +    repo = "mass-delivery";
> +    rev = "7b936b3e557a152064e5b05b1418a132271485ac";
> +    sha256 = "G1QNJpbNTNY6NQqNxLn68glnQEWKKZ5prINhUGPSOO0=";
> +  };

It is much easier to use fetchSubmodules = true here. Also please use systemd variants for the libraries under 3rd party. libirc probably should be added to nixpkgs.

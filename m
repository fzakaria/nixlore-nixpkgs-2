From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:15:11 +0000
Message-ID: <240498.rc1267264345@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266006735@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266006735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267264345
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/pyproject.toml b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/pyproject.toml
> @@ -0,0 +1,23 @@
> [...]
> +
> +[tool.black]
> +line-length = 120
> +
> +[tool.ruff]
> +select = ["E", "F", "B"]
> +# Set line length to 88 characters
> +line-length = 120

It is! That was a bad copy-paste.

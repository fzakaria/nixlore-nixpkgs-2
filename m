From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotdl: 3.5.0 -> 3.5.1
Date: Sat, 10 Apr 2021 15:15:14 +0000
Message-ID: <119035.rc611056838@nixpkgs.nixlore.dev>
In-Reply-To: <119035.rc611056490@nixpkgs.nixlore.dev>
References: <119035@nixpkgs.nixlore.dev> <119035.rc611056490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119035#discussion_r611056838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-subprocess/default.nix b/pkgs/development/python-modules/pytest-subprocess/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "pytest-subprocess";
> +    rev = version;
> +    sha256 = "16ghwyv1vy45dd9cysjvcvvpm45958x071id2qrvgaziy2j6yx3j";
> +  };
> +
> +  buildInputs = [
> +    pytest
> +  ];

It's in `install_requires`.
But we support different versions of `pytest`.

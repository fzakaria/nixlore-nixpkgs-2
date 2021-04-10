From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotdl: 3.5.0 -> 3.5.1
Date: Sat, 10 Apr 2021 15:11:52 +0000
Message-ID: <119035.rc611056490@nixpkgs.nixlore.dev>
In-Reply-To: <119035.patch.c69e6e52e8e9@nixpkgs.nixlore.dev>
References: <119035@nixpkgs.nixlore.dev> <119035.patch.c69e6e52e8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119035#discussion_r611056490
X-GitHub-Login: SuperSandro2000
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

Why is this required? Maybe we can just patch it out? If it is required to build the package it needs to be nativeBuildInputs.

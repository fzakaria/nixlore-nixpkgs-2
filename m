From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Mon, 27 Sep 2021 08:29:16 +0000
Message-ID: <138849.rc716471144@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc714332487@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc714332487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r716471144
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  doCheck = false;

Added.

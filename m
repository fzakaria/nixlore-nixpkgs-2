From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Thu, 07 Oct 2021 11:53:28 +0000
Message-ID: <138849.rc724106698@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc713923427@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc713923427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r724106698
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule-docker/default.nix b/pkgs/development/python-modules/molecule-docker/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkPhase = "true";

@SuperSandro2000 Up! Is that a valid reason to disable tests? Is there anything else missing?

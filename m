From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sfepy: 2022.1 -> 2022.3
Date: Sun, 08 Jan 2023 21:56:41 +0000
Message-ID: <203386.rc1064208229@nixpkgs.nixlore.dev>
In-Reply-To: <203386.rc1051682235@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev> <203386.rc1051682235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386#discussion_r1064208229
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvista/default.nix b/pkgs/development/python-modules/pyvista/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +    pillow
> +    pooch
> +    scooby
> +    vtk
> +  ];
> +
> +  # Tests require pgrep

I think the comment is wrong, so I removed it. I guess I'll test with `pytestCheckHook`, but I don't have enough computing resources right now.

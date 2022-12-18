From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sfepy: 2022.1 -> 2022.3
Date: Sun, 18 Dec 2022 23:07:03 +0000
Message-ID: <203386.rc1051682235@nixpkgs.nixlore.dev>
In-Reply-To: <203386.patch.8e00e58c117b@nixpkgs.nixlore.dev>
References: <203386@nixpkgs.nixlore.dev> <203386.patch.8e00e58c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203386#discussion_r1051682235
X-GitHub-Login: SuperSandro2000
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

pgrep from pcrocps does not work?

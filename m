From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyg4ometry: init at 1.0.2
Date: Wed, 09 Aug 2023 19:50:50 +0000
Message-ID: <188437.rc1289124026@nixpkgs.nixlore.dev>
In-Reply-To: <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev> <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437#discussion_r1289124026
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyg4ometry/default.nix b/pkgs/development/python-modules/pyg4ometry/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  ];
> +  checkInputs = [
> +    root
> +  ];
> +
> +  doCheck = true;
> +  # gdml fails with git.exc.InvalidGitRepositoryError
> +  # paraview requires paraview

[paraview seems to be packaged](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/graphics/paraview/default.nix#L104), please try including it in the tests or provide a reason for its exclusion.

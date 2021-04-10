From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Sat, 10 Apr 2021 14:24:10 +0000
Message-ID: <102060.rc611051003@nixpkgs.nixlore.dev>
In-Reply-To: <102060.rc514480930@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.rc514480930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r611051003
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # I did not investigate whether/why the others are listed yet:
> +  #
> +  #[tool.poetry.dev-dependencies]
> +  #pylint = "^2.4"
> +  #rope = "^0.14.0"
> +  #isort = "^4.3"
> +
> +  checkInputs = [ pytest ];

Thanks for the suggestions. Tests are running now (about to push a rebased commit).

`pytest` runs the `unittest`-based tests, after adding `pytestCheckHook` and removing the `checkPhase` (which I had duplicated from the diagrams instructions).

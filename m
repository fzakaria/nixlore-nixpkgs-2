From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Thu, 29 Oct 2020 18:33:38 +0000
Message-ID: <102060.rc514480930@nixpkgs.nixlore.dev>
In-Reply-To: <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r514480930
X-GitHub-Login: mweinelt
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

That seems wrong, when the checkPhase is actually using `python -m unittest`.

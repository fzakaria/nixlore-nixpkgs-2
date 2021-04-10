From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Sat, 10 Apr 2021 16:46:12 +0000
Message-ID: <102060.rc611066648@nixpkgs.nixlore.dev>
In-Reply-To: <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.patch.5e5a40b1ee0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r611066648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  patches = [ ./build_poetry.patch ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # Despite living in 'tool.poetry.dependencies',
> +  # these are only used at build time to process the image resource files
> +  nativeBuildInputs = [ black inkscape imagemagick jinja2 poetry round ];

Can we use poetry-core?

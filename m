From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Thu, 13 Jul 2023 12:20:53 +0000
Message-ID: <241558.rc1262479555@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1262479555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +    typing-extensions
> +  ] ++ markdown-it-py.optional-dependencies.linkify;
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    hatch-requirements-txt
> +    hatch-fancy-pypi-readme
> +  ];

Move these above `propagatedBuildInputs`.

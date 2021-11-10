From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.jedi-lanugage-server: init at 0.34.8
Date: Wed, 10 Nov 2021 15:52:05 +0000
Message-ID: <145372.rc746727498@nixpkgs.nixlore.dev>
In-Reply-To: <145372.patch.c02d778b1c07@nixpkgs.nixlore.dev>
References: <145372@nixpkgs.nixlore.dev> <145372.patch.c02d778b1c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145372#discussion_r746727498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    docstring-to-markdown
> +    jedi
> +    pygls
> +  ];
> +
> +  # No tests are published with pypi package

There are some on GitHub, please fetch from there instead.

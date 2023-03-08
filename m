From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 21:09:35 +0000
Message-ID: <217532.rc1130025706@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129326782@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129326782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1130025706
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-voiceover/default.nix b/pkgs/development/python-modules/manim-voiceover/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-xdist
> +    pytestCheckHook
> +
> +  ];
> +
> +  doCheck = false;

Tests just test the import like `pythonImportsCheck` so I am ignoring them.

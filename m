From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 12:05:24 +0000
Message-ID: <217532.rc1129326782@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1129326782
X-GitHub-Login: SuperSandro2000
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

Not sure what the test does https://github.com/ManimCommunity/manim-voiceover/blob/main/tests/test_install.py

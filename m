From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 12:06:01 +0000
Message-ID: <217532.rc1129327396@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.9a7b652b8600@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.9a7b652b8600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1129327396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sox/default.nix b/pkgs/development/python-modules/sox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

https://github.com/rabitt/pysox/tree/master/tests

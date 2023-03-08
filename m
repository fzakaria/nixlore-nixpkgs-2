From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 12:04:30 +0000
Message-ID: <217532.rc1129325751@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1129325751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-voiceover/default.nix b/pkgs/development/python-modules/manim-voiceover/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "manim-voiceover";
> +  format = "pyproject";
> +  version = "0.3.0";
> +  disabled = pythonOlder "3.7";
> +
> +  extras = [ "gtts" "recorder" ];

This should probably be in passthru.optional-dependencies

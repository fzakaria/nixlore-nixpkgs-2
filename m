From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 21:23:14 +0000
Message-ID: <217532.rc1130037134@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129325751@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129325751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1130037134
X-GitHub-Login: FaustXVI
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

Done

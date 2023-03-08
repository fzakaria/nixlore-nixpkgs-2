From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 12:04:08 +0000
Message-ID: <217532.rc1129325338@nixpkgs.nixlore.dev>
In-Reply-To: <217532.patch.750d1ed2b19a@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.patch.750d1ed2b19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1129325338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanhash3/default.nix b/pkgs/development/python-modules/humanhash3/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    hash = "sha256-ia4V9gNL2wflOsKy4kbMcTGUB2bSsrcLc5jdJ8ZAsas=";
> +  };
> +

```suggestion

  # has no tests
  doCheck = false;

```

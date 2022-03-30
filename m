From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 15:33:36 +0000
Message-ID: <166081.rc838688005@nixpkgs.nixlore.dev>
In-Reply-To: <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838688005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rev = "e7ef84c83db25f5b5b4c8549069135331b5ceeb2";
> +    sha256 = "1x76zm5c9nz8a927197vwxskak5lm36zwnpviabwgb9ik367413w";
> +  };
> +  xash3d = fetchFromGitHub {
> +    fetchSubmodules = true;
> +    owner = "FWGS";
> +    repo = "xash3d";
> +    rev = "v0.19.2";

The version number should be substituted with the one from version.

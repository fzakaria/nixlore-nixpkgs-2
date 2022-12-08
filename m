From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gazelle-origin: init at 3.0.0
Date: Thu, 08 Dec 2022 08:37:02 +0000
Message-ID: <203542.rc1043066743@nixpkgs.nixlore.dev>
In-Reply-To: <203542.patch.78eb8d67272e@nixpkgs.nixlore.dev>
References: <203542@nixpkgs.nixlore.dev> <203542.patch.78eb8d67272e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203542#discussion_r1043066743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gazelle-origin/default.nix b/pkgs/tools/misc/gazelle-origin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # Use the spinfast319 fork, since it seems that upstream
> +    # at <https://github.com/x1ppy/gazelle-origin> is inactive
> +    owner = "spinfast319";
> +    rev = version;
> +    hash = "sha256-+yMKnfG2f+A1/MxSBFLaHfpCgI2m968iXqt+2QanM/c=";
> +  };
> +
> +  buildInputs = with python3Packages; [ setuptools ];

Same as the other package

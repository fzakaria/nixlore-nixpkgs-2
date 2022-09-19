From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.overpy: init at 0.6
Date: Mon, 19 Sep 2022 11:36:18 +0000
Message-ID: <191891.rc974148383@nixpkgs.nixlore.dev>
In-Reply-To: <191891.patch.11804e7aeba1@nixpkgs.nixlore.dev>
References: <191891@nixpkgs.nixlore.dev> <191891.patch.11804e7aeba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191891#discussion_r974148383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/overpy/default.nix b/pkgs/development/python-modules/overpy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DinoTools";
> +    repo = "python-overpy";
> +    rev = version;
> +    hash = "sha256-Tl+tzxnPASL4J6D/BYCEWhXe/mI12OVgNT5lyby3s7A=";
> +  };
> +
> +  nativeBuildInputs = [ pytest-runner ];  # pytest-runner included in setup file

Patch `pytest-runner` out in `setup.py`. It should work without it.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Wed, 03 Mar 2021 14:13:06 +0000
Message-ID: <112434.rc586449253@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.57542662e9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r586449253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    owner = "angr";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-TpjDcCl+hhLwK2h7U5pVekXfFbft5Bjz/57JGxOHvrQ=";
> +  };
> +
> +  # Binary files from https://github.com/angr/binaries (only used for testing and only here)
> +  binaries = fetchFromGitHub {

This should be moved to let in.

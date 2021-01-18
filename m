From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycocotools: init at 2.0.0
Date: Mon, 18 Jan 2021 19:46:53 +0000
Message-ID: <90127.rc559768420@nixpkgs.nixlore.dev>
In-Reply-To: <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
References: <90127@nixpkgs.nixlore.dev> <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90127#discussion_r559768420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycocotools/default.nix b/pkgs/development/python-modules/pycocotools/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  checkInputs = [
> +    numpy
> +    pytest
> +    matplotlib
> +  ];
> +
> +  # No tests available on pypi.org
> +  doCheck = false;

Are they on github?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygsl: init at 2.3.3
Date: Tue, 27 Jun 2023 10:03:01 +0000
Message-ID: <238058.rc1243483821@nixpkgs.nixlore.dev>
In-Reply-To: <238058.patch.4d8973239b0d@nixpkgs.nixlore.dev>
References: <238058@nixpkgs.nixlore.dev> <238058.patch.4d8973239b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238058#discussion_r1243483821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pkgs.gsl
> +  ];
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  preCheck = ''
> +    # have to move out of the source directory for some reason

Try setting PYTHONPATH to site-packages in out

From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Fri, 16 Dec 2022 18:02:43 +0000
Message-ID: <189542.rc1051020158@nixpkgs.nixlore.dev>
In-Reply-To: <189542.rc1047392197@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev> <189542.rc1047392197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#discussion_r1051020158
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    regex
> +  ];
> +
> +  # No tests implemented.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python port of material-color-utilities used for Material You colors";

Done. Though, I chose the Pypi page instead of the [Git repo](https://github.com/avanishsubbiah/material-color-utilities-python) since the Git repo seems to be out of date and not properly tagged. Not exactly relevant for a homepage but might as well make it easier to see the preferred page whenever an update comes.

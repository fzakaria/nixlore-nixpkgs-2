From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 13 Dec 2022 16:19:55 +0000
Message-ID: <189542.rc1047392068@nixpkgs.nixlore.dev>
In-Reply-To: <189542.patch.b34aec224d23@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev> <189542.patch.b34aec224d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#discussion_r1047392068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pillow
> +    regex
> +  ];
> +
> +  # No tests implemented.
> +  doCheck = false;

Missing pythonImportsCheck

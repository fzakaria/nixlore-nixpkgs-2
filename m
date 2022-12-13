From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 13 Dec 2022 16:20:00 +0000
Message-ID: <189542.rc1047392197@nixpkgs.nixlore.dev>
In-Reply-To: <189542.patch.b34aec224d23@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev> <189542.patch.b34aec224d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#discussion_r1047392197
X-GitHub-Login: SuperSandro2000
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

Missing homepage

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.gymnasium: 0.29.0 -> 0.29.1
Date: Wed, 23 Aug 2023 08:58:08 +0000
Message-ID: <250554.rc1302707926@nixpkgs.nixlore.dev>
In-Reply-To: <250554.patch.8fef15abdb43@nixpkgs.nixlore.dev>
References: <250554@nixpkgs.nixlore.dev> <250554.patch.8fef15abdb43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250554#discussion_r1302707926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybox2d/default.nix b/pkgs/development/python-modules/pybox2d/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "Box2D"
> +    "Box2D._Box2D"
> +  ];
> +
> +  # Tests need to start GUI windows.

We can't achieve this with xvfb-run?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ripe-atlas-cousteau: init at 1.5.1
Date: Thu, 18 Aug 2022 17:36:33 +0000
Message-ID: <155270.rc949421514@nixpkgs.nixlore.dev>
In-Reply-To: <155270.patch.473c29d8b30f@nixpkgs.nixlore.dev>
References: <155270@nixpkgs.nixlore.dev> <155270.patch.473c29d8b30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155270#discussion_r949421514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "ripe.atlas.cousteau"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python client library for RIPE ATLAS API";

Please strip A python.

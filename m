From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ripe-atlas-cousteau: init at 1.5.1
Date: Wed, 13 Jul 2022 04:54:02 +0000
Message-ID: <155270.rc919646851@nixpkgs.nixlore.dev>
In-Reply-To: <155270.patch.473c29d8b30f@nixpkgs.nixlore.dev>
References: <155270@nixpkgs.nixlore.dev> <155270.patch.473c29d8b30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155270#discussion_r919646851
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ripe-atlas-cousteau";
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "RIPE-NCC";
> +    repo = pname;
> +    # TODO: remove this if when https://github.com/RIPE-NCC/ripe-atlas-cousteau/issues/59 is closed.

The issue referencing is closed.

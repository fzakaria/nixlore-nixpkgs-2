From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ripe-atlas-cousteau: init at 1.5.1
Date: Wed, 17 Aug 2022 16:34:14 +0000
Message-ID: <155270.rc948181514@nixpkgs.nixlore.dev>
In-Reply-To: <155270.rc919646851@nixpkgs.nixlore.dev>
References: <155270@nixpkgs.nixlore.dev> <155270.rc919646851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155270#discussion_r948181514
X-GitHub-Login: RaitoBezarius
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

This is fixed.

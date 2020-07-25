From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 10:53:56 +0000
Message-ID: <93792.rc460393045@nixpkgs.nixlore.dev>
In-Reply-To: <93792.patch.8a2175ba2925@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.patch.8a2175ba2925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460393045
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyphotonfile/default.nix b/pkgs/development/python-modules/pyphotonfile/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +let
> +  version = "0.2.1";
> +in
> +buildPythonPackage {
> +  pname = "pyphotonfile";
> +  inherit version;
> +  propagatedBuildInputs = [ pillow numpy ];
> +  src = fetchurl {

use `fetchFromGitHub`

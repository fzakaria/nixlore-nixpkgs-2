From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 10:48:58 +0000
Message-ID: <93792.rc460392678@nixpkgs.nixlore.dev>
In-Reply-To: <93792.patch.6c169418afc3@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.patch.6c169418afc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460392678
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sl1-to-photon/default.nix b/pkgs/applications/misc/sl1-to-photon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +let
> +  version = "0.1.3";
> +in
> + buildPythonApplication {
> +  pname = "sl1-to-photon";
> +  inherit version;
> +
> +  src = fetchurl {

use `fetchFromGitHub` instead

From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Thu, 28 Jul 2022 02:38:14 +0000
Message-ID: <180507.rc931730658@nixpkgs.nixlore.dev>
In-Reply-To: <180507.rc931312758@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.rc931312758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r931730658
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scalp/default.nix b/pkgs/applications/science/math/scalp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "scalp";
> +  version = "63";
> +
> +  src = fetchgit {
> +    url = "https://digidev.digi.e-technik.uni-kassel.de/git/scalp.git";

Actually, using a third-party mirror now seems less trusty, since it's not published by the authors.

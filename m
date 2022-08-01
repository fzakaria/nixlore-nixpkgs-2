From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Mon, 01 Aug 2022 22:46:14 +0000
Message-ID: <180507.rc934974302@nixpkgs.nixlore.dev>
In-Reply-To: <180507.rc931312758@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.rc931312758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r934974302
X-GitHub-Login: SuperSandro2000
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

gitlab.freedesktop.org, the gitlab instance of freedesktop which has half of x11, wayland and more is not sketchy at all.

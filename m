From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Tue, 02 Aug 2022 12:08:56 +0000
Message-ID: <180507.rc935499504@nixpkgs.nixlore.dev>
In-Reply-To: <180507.rc931312758@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.rc931312758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r935499504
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

sketchy means that the posted link above has no information at all except that git repo and happens to be a 4th level subdomain of an university. That could almost be anything. Where is the project page, contact information, web git, something?

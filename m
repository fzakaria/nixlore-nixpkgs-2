From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Mon, 01 Aug 2022 23:31:36 +0000
Message-ID: <180507.rc934992477@nixpkgs.nixlore.dev>
In-Reply-To: <180507.rc931312758@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.rc931312758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r934992477
X-GitHub-Login: wegank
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

I mean, their instance should have been less sketchy than a random link from a random university, but it was literally down on [June 12](https://people.freedesktop.org/~cbrill/dri-log/index.php?channel=freedesktop&highlight_names=&date=2022-06-12) and [July 30](https://people.freedesktop.org/~cbrill/dri-log/index.php?channel=freedesktop&highlight_names=&date=2022-07-30), each time for over 10 hours.

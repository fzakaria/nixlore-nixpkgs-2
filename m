From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Mon, 07 Dec 2020 20:29:56 +0000
Message-ID: <103338.rc537810825@nixpkgs.nixlore.dev>
In-Reply-To: <103338.rc521201471@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.rc521201471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r537810825
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "siril";
> +  version = "0.99.6";
> +
> +  src = fetchgit {

Fixed by adding submodule dep as another derivation. I realized the submodule is 3rd party, and used by other projects so mine as well make it into a derivation.

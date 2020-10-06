From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multilockscreen: init at 1.0.0
Date: Tue, 06 Oct 2020 03:30:40 +0000
Message-ID: <99688.rc499986192@nixpkgs.nixlore.dev>
In-Reply-To: <99688.rc499982320@nixpkgs.nixlore.dev>
References: <99688@nixpkgs.nixlore.dev> <99688.rc499982320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99688#discussion_r499986192
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/multilockscreen/default.nix b/pkgs/misc/screensavers/multilockscreen/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "multilockscreen";
> +  version = "3.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jeffmhubbard";
> +    repo = "multilockscreen";
> +    rev = "869e17b134a3687e3147fa06a051b052820ece87";

When I created this derivation, there were no tags.
Looks like there is now a single tag for `v1.0.0`, so I have updated the derivation to use that.

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Fri, 29 Jul 2022 20:37:37 +0000
Message-ID: <183164.rc933601518@nixpkgs.nixlore.dev>
In-Reply-To: <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r933601518
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "somebar";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://git.sr.ht/~raphi/somebar/archive/${version}.tar.gz";
> +    sha256 = "sha256-lCBjnwUeJ4R6jVy36KjFkUG7pn6WYA+Xkb0l43Fc0Mw=";
> +  };

Use `fetchFromSourcehut` here.

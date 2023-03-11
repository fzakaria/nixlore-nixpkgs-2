From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf1: init at 1.100.14
Date: Sat, 11 Mar 2023 16:38:00 +0000
Message-ID: <220665.rc1133117836@nixpkgs.nixlore.dev>
In-Reply-To: <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
References: <220665@nixpkgs.nixlore.dev> <220665.patch.e1c9a1995b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220665#discussion_r1133117836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf1/default.nix b/pkgs/applications/misc/polar-bookshelf1/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  # fetching a .deb because there's no easy way to package this Electron app
> +  src = fetchurl {
> +    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
> +    hash = "sha256-5xa+Nwu0p1x5DLn1GNI0HDt7GtBGoFQ/9qGTeq9uBgU=";
> +  };
> +
> +  buildInputs = [
> +    gsettings-desktop-schemas

ASCIIbetical.

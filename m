From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseat: init at 0.5.0
Date: Tue, 16 Mar 2021 22:08:44 +0000
Message-ID: <116545.rc595574686@nixpkgs.nixlore.dev>
In-Reply-To: <116545.patch.3a93da0a5849@nixpkgs.nixlore.dev>
References: <116545@nixpkgs.nixlore.dev> <116545.patch.3a93da0a5849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116545#discussion_r595574686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libseat/default.nix b/pkgs/development/libraries/libseat/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libseat";
> +  version = "0.5.0";
> +
> +  src = fetchurl {
> +    url = "https://git.sr.ht/~kennylevinsen/seatd/archive/${version}.tar.gz";

Please use fetchsourcehut.

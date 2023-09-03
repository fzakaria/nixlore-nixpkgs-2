From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] posy-cursors: init at 1.6
Date: Sun, 03 Sep 2023 21:41:18 +0000
Message-ID: <253172.rc1314320602@nixpkgs.nixlore.dev>
In-Reply-To: <253172.r1608581733@nixpkgs.nixlore.dev>
References: <253172@nixpkgs.nixlore.dev> <253172.r1608581733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253172#discussion_r1314320602
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/posy-cursors/default.nix b/pkgs/data/icons/posy-cursors/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "posy-cursors";
> +  version = "1.6";
> +
> +  src = fetchgit {
> +    url = "https://github.com/simtrami/posy-improved-cursor-linux";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-i0N/QB5uzqHapMCDl6h6PWPJ4GOAyB1ds9qlqmZacLY=";

Can you use `hash` ?

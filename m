From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Fri, 04 Aug 2023 20:33:42 +0000
Message-ID: <234019.rc1284827580@nixpkgs.nixlore.dev>
In-Reply-To: <234019.rc1233315501@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.rc1233315501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1284827580
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +in rustPlatform.buildRustPackage {
> +  pname = "natural-pong";
> +  version = "0.1.0";
> +  cargoHash = "sha256-jfeQjZrGyGXQ298naakiDpSlbl116ZKyi0RBkLnlwsA=";
> +
> +  buildInputs = buildInputs;
> +  nativeBuildInputs = nativeBuildInputs;
> +  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;

`finalAttrs` was not implemented yet outside mkDerivation

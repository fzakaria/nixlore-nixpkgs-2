From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 02:50:13 +0000
Message-ID: <90260.rc442603251@nixpkgs.nixlore.dev>
In-Reply-To: <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev> <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#discussion_r442603251
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -69835,6 +69835,22 @@ self: {
> [...]
> +       version = "0.3.1.0";
> +       sha256 = "1ng5hl3f4zyihz0p96kqrhr0kihcnnlbs3ridfdr16aaqm5by82z";
> +       libraryHaskellDepends = [
> +         base constraints-extras containers dependent-sum
> +       ];
> +       description = "Dependent finite maps (partial dependent products)";
> +       license = "unknown";
> +       hydraPlatforms = stdenv.lib.platforms.none;

This seems unfortunate.  Maybe something needs to be fixed upstream??

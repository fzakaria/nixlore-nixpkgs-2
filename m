From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 12:20:58 +0000
Message-ID: <91279.rc445515543@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445444543@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445515543
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -183146,6 +183142,17 @@ self: {
> [...]
> +     mkDerivation {
> +       pname = "opentelemetry";
> +       version = "0.4.0";
> +       sha256 = "1wp6r6625qangiw3lk2nj64khbb0jnp7rxb8s78q37icpdax9ck8";
> +       libraryHaskellDepends = [ base bytestring exceptions ];
> +       license = stdenv.lib.licenses.asl20;
> +       hydraPlatforms = stdenv.lib.platforms.none;
> +     }) {};

This was a leftover from an earlier version of this PR. I ran hackage2nix to fix this, sorry about that.

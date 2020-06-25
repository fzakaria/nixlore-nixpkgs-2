From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 09:56:31 +0000
Message-ID: <91279.rc445444543@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445444543
X-GitHub-Login: cdepillabout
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

Do you know where this comes from?

It doesn't look like you've added `opentelemetry` to the `extra-packages` section in `configuration-hackage2nix.yaml`?

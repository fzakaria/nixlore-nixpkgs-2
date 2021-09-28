From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Tue, 28 Sep 2021 05:51:03 +0000
Message-ID: <139534.rc717243874@nixpkgs.nixlore.dev>
In-Reply-To: <139534.rc716209616@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev> <139534.rc716209616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#discussion_r717243874
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/hledger-check-fancyassertions/default.nix b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
> @@ -0,0 +1,40 @@
> +{lib, stdenv, haskellPackages, fetchurl, writers, ghc}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hledger-check-fancyassertions";
> +  version = haskellPackages.hledger-lib.version;
> +
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/simonmichael/hledger/hledger-lib-${version}/bin/hledger-check-fancyassertions.hs";

I understand what you say and changed my code but I don't understand why you would want me to use a commit id instead of a tag.

From: "jamespwilliams" <jamespwilliams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DevelOverrideGlobalRequire: init at 0.001
Date: Sun, 16 Jul 2023 07:39:06 +0000
Message-ID: <243667.rc1264628026@nixpkgs.nixlore.dev>
In-Reply-To: <243667.rc1264576424@nixpkgs.nixlore.dev>
References: <243667@nixpkgs.nixlore.dev> <243667.rc1264576424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243667#discussion_r1264628026
X-GitHub-Login: jamespwilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7304,6 +7304,20 @@ let
> [...]
> +    pname = "Devel-OverrideGlobalRequire";
> +    version = "0.001";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Devel-OverrideGlobalRequire-0.001.tar.gz";
> +      sha256 = "0791892de3ae292af4a94e382f21db1ee88210875031851e6ea82c3410785ef9";
> +    };
> +    meta = {
> +      homepage = "https://metacpan.org/release/Devel-OverrideGlobalRequire";

/release is what `nix-generate-from-cpan` generates, and it seems like almost all the other links in `perl-packages.nix` also use the /release path, so I think /release is fine to leave

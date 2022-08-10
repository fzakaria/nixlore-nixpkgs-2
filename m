From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioperl: init at 1.7.8
Date: Wed, 10 Aug 2022 00:01:19 +0000
Message-ID: <185691.rc941896254@nixpkgs.nixlore.dev>
In-Reply-To: <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
References: <185691@nixpkgs.nixlore.dev> <185691.patch.4d51d66e2ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185691#discussion_r941896254
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,23 @@ let
> [...]
> +    pname = "BioPerl";
> +    version = "1.7.8";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/C/CJ/CJFIELDS/BioPerl-1.7.8.tar.gz";
> +      sha256 = "c490a3be7715ea6e4305efd9710e5edab82dabc55fd786b6505b550a30d71738";
> +    };
> +    buildInputs = [ ModuleBuild TestMemoryCycle TestWeaken TestDeep TestWarn TestException TestDifferences ];
> +    # We add the dependencies manually

Pls remove this comment

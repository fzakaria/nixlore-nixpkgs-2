From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CPAN: 2.28 -> 2.29
Date: Sat, 29 Jan 2022 17:16:07 +0000
Message-ID: <157176.rc795076361@nixpkgs.nixlore.dev>
In-Reply-To: <157176.patch.e6d73949cff6@nixpkgs.nixlore.dev>
References: <157176@nixpkgs.nixlore.dev> <157176.patch.e6d73949cff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157176#discussion_r795076361
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4043,12 +4043,12 @@ let
> [...]
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/A/AN/ANDK/CPAN-2.28.tar.gz";
> -      sha256 = "39d357489283d479695027640d7fc25b42ec3c52003071d1ec94496e34af5974";
> +      url = "mirror://cpan/authors/id/A/AN/ANDK/CPAN-2.29.tar.gz";
> +      sha256 = "1f55672efd505a9baacfa1924d115362120aa6bf8efab7a17c7cb090b17ccc41";
>      };
> -    propagatedBuildInputs = [ ArchiveZip CPANChecksums CPANPerlReleases Expect FileHomeDir LWP LogLog4perl ModuleBuild TermReadKey YAML YAMLLibYAML YAMLSyck ];
> +    propagatedBuildInputs = [ ArchiveZip CPANChecksums CPANPerlReleases CompressBzip2 Expect FileHomeDir FileWhich LWP LogLog4perl ModuleSignature TermReadKey TextGlob YAML YAMLLibYAML YAMLSyck ];

`IOSocketSSL` should be added so HTTP::Tiny can get packages from https://cpan.org

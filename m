From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BioDBHTS : init 3.01
Date: Mon, 10 Oct 2022 23:06:57 +0000
Message-ID: <186459.rc991692532@nixpkgs.nixlore.dev>
In-Reply-To: <186459.patch.5a7558f2b034@nixpkgs.nixlore.dev>
References: <186459@nixpkgs.nixlore.dev> <186459.patch.5a7558f2b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186459#discussion_r991692532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1521,6 +1521,28 @@ let
> [...]
> +    pname = "Bio-DB-HTS";
> +    version = "3.01";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/A/AV/AVULLO/Bio-DB-HTS-3.01.tar.gz";
> +      sha256 = "12a6bc1f579513cac8b9167cce4e363655cc8eba26b7d9fe1170dfe95e044f42";
> +    };
> +    propagatedBuildInputs = [ BioPerl ];
> +    buildInputs = with pkgs; [ htslib zlib ];

```suggestion

    buildInputs = [ htslib zlib ];

    propagatedBuildInputs = [ BioPerl ];
```

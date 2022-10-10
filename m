From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 22:49:23 +0000
Message-ID: <186464.rc991685802@nixpkgs.nixlore.dev>
In-Reply-To: <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991685802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = {
> +      homepage = "https://github.com/bioperl/bioperl-ext";
> +      description = "Write Perl Subroutines in Other Programming Languages";
> +      longDescription = ''
> +Part of BioPerl Extensions (BioPerl-Ext) distribution, a collection of Bioperl C-compiled extensions. These are no longer maintained but needed for Ensembl-VEP (annotation
> +for genomics).
> +No longer maintainted, it is still used for faster alignment in Ensembl VEP tools.
> +      '';

```suggestion
      longDescription = ''
        Part of BioPerl Extensions (BioPerl-Ext) distribution, a collection of Bioperl C-compiled extensions.
      '';
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gatk : init at 4.2.6.1
Date: Sat, 03 Sep 2022 18:55:20 +0000
Message-ID: <185819.rc962191450@nixpkgs.nixlore.dev>
In-Reply-To: <185819.patch.95da30390282@nixpkgs.nixlore.dev>
References: <185819@nixpkgs.nixlore.dev> <185819.patch.95da30390282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185819#discussion_r962191450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/gatk/default.nix b/pkgs/applications/science/biology/gatk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    high-throughput sequencing data, and bundles the popular Picard toolkit.
> +
> +    These tools were primarily designed to process exomes and whole genomes
> +    generated with Illumina sequencing technology, but they can be adapted to handle
> +    a variety of other technologies and experimental designs. And although it was
> +    originally developed for human genetics, the GATK has since evolved to handle
> +    genome data from any organism, with any level of ploidy.
> +    '';

```suggestion
    longDescription = ''
      The GATK is the industry standard for identifying SNPs and indels in germline
      DNA and RNAseq data. Its scope is now expanding to include somatic short variant
      calling, and to tackle copy number (CNV) and structural variation (SV). In
      addition to the variant callers themselves, the GATK also includes many
      utilities to perform related tasks such as processing and quality control of
      high-throughput sequencing data, and bundles the popular Picard toolkit.

      These tools were primarily designed to process exomes and whole genomes
      generated with Illumina sequencing technology, but they can be adapted to handle
      a variety of other technologies and experimental designs. And although it was
      originally developed for human genetics, the GATK has since evolved to handle
      genome data from any organism, with any level of ploidy.
    '';
```

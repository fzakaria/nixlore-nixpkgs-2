From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Static bioinformatics packages: samtools, megahit, prodigal, and bwa
Date: Wed, 04 May 2022 22:55:54 +0000
Message-ID: <171469.c1118007394@nixpkgs.nixlore.dev>
In-Reply-To: <171469@nixpkgs.nixlore.dev>
References: <171469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171469#issuecomment-1118007394
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-static is working for me on x86_64-linux:
```
1 package marked as broken and skipped:
truvari

2 packages failed to build:
python310Packages.cnvkit python39Packages.cnvkit

19 packages built:
angsd bcftools bwa deeptools delly htslib megahit mosdepth nimPackages.hts-nim octopus-caller platypus python310Packages.HTSeq python310Packages.bwapy python310Packages.pysam python39Packages.HTSeq python39Packages.bwapy python39Packages.pysam samtools tebreak
```

CNVKit failure is unrelated.

Static builds for prodigal, megahit, samtools, and BWA all working for me on x86_64-linux.

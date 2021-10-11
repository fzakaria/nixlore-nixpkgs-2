From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htslib,samtools: 1.11 -> 1.13; pythonPackages.pysam: 0.16.0.1 -> 0.17.0
Date: Mon, 11 Oct 2021 23:46:17 +0000
Message-ID: <141301.c940522139@nixpkgs.nixlore.dev>
In-Reply-To: <141301@nixpkgs.nixlore.dev>
References: <141301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141301#issuecomment-940522139
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some downstream expressions failing to build:

```
10 packages failed to build:
deeptools lumpy python38Packages.HTSeq python38Packages.cnvkit python38Packages.pysam python39Packages.HTSeq python39Packages.cnvkit python39Packages.pysam tebreak truvari

8 packages built:
bcftools delly htslib mosdepth nimPackages.hts-nim octopus-caller platypus samtools
```

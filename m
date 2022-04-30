From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.15 -> 1.16
Date: Sat, 30 Apr 2022 21:39:45 +0000
Message-ID: <168109.c1114058232@nixpkgs.nixlore.dev>
In-Reply-To: <168109@nixpkgs.nixlore.dev>
References: <168109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168109#issuecomment-1114058232
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168109` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- truvari

  2 packages failed to build:

- python310Packages.cnvkit
- python39Packages.cnvkit

  7 packages built:

- bcftools
- deeptools
- python310Packages.HTSeq
- python310Packages.pysam
- python39Packages.HTSeq
- python39Packages.pysam
- tebreak
```console
error: builder for '/nix/store/5d2izrk01ir61hvpgv5ddhdnx02cr3a8-python3.9-CNVkit-0.9.7.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/p2hmvgnp58pq4i68a412pb466f5kr7wn-python3.9-CNVkit-0.9.7/lib/python3.9/site-packages/skgenome/tabio/__init__.py", line 74, in read
       >     dframe = reader(infile, **kwargs)
       >   File "/nix/store/p2hmvgnp58pq4i68a412pb466f5kr7wn-python3.9-CNVkit-0.9.7/lib/python3.9/site-packages/skgenome/tabio/vcfio.py", line 30, in read_vcf
       >     raise ValueError("Must give a VCF filename, not open file handle: %s"
       > ValueError: Must give a VCF filename, not open file handle: file `b'formats/nosample.vcf'` does not have valid header (mode=`b'r'`) - is it VCF/BCF format?
       >
       > ----------------------------------------------------------------------
       > Ran 10 tests in 2.791s
       >
       > FAILED (errors=1)
       For full logs, run 'nix log /nix/store/5d2izrk01ir61hvpgv5ddhdnx02cr3a8-python3.9-CNVkit-0.9.7.drv'.
error: builder for '/nix/store/r63gphk3s5h384vr4saja0fvqfc0h90m-python3.10-CNVkit-0.9.7.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/v4rsmmiap51bl9ldwinkf82gqbcx6dgy-python3.10-CNVkit-0.9.7/lib/python3.10/site-packages/skgenome/tabio/__init__.py", line 74, in read
       >     dframe = reader(infile, **kwargs)
       >   File "/nix/store/v4rsmmiap51bl9ldwinkf82gqbcx6dgy-python3.10-CNVkit-0.9.7/lib/python3.10/site-packages/skgenome/tabio/vcfio.py", line 30, in read_vcf
       >     raise ValueError("Must give a VCF filename, not open file handle: %s"
       > ValueError: Must give a VCF filename, not open file handle: file `b'formats/nosample.vcf'` does not have valid header (mode=`b'r'`) - is it VCF/BCF format?
       >
       > ----------------------------------------------------------------------
       > Ran 10 tests in 2.614s
       >
       > FAILED (errors=1)
       For full logs, run 'nix log /nix/store/r63gphk3s5h384vr4saja0fvqfc0h90m-python3.10-CNVkit-0.9.7.drv'.
error: 2 dependencies of derivation '/nix/store/7sh803d4rfcn5pdvfkayyrg8bnc7zh2s-review-shell.drv' failed to build
```

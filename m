From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Fri, 30 Oct 2020 02:23:56 +0000
Message-ID: <100814.c719130750@nixpkgs.nixlore.dev>
In-Reply-To: <100814@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#issuecomment-719130750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are getting there. Only 9 more builds and we are green.

Result of `nixpkgs-review pr 100814` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- deeptools
- python37Packages.HTSeq
- python37Packages.cnvkit
- python37Packages.pysam
- python38Packages.HTSeq
- python38Packages.cnvkit
- python38Packages.pysam
- tebreak
- truvari

  4 packages built:

- lumpy
- python27Packages.HTSeq
- python27Packages.pysam
- samtools
```
ls/vcfisec.c.pysam.o build/temp.linux-x86_64-3.8/bcftools/mpileup.c.pysam.o build/temp.linux-x86_64-3.8/bcftools/vcfsom.c.pysam.o -L/build/source/pysam -L/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/lib -Lbuild/lib.linux-x86_64-3.8/pysam -Lbuild/lib.linux-x86_64-3.8/pysam -Lbuild/lib.linux-x86_64-3.8/pysam -L/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/lib -lz -lhts -lchtslib.cpython-38-x86_64-linux-gnu -o build/lib.linux-x86_64-3.8/pysam/libcbcftools.cpython-38-x86_64-linux-gnu.so -Wl,-rpath,$ORIGIN
building 'pysam.libcutils' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/include -I/build/source/samtools -I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/include/python3.8 -c pysam/libcutils.c -o build/temp.linux-x86_64-3.8/pysam/libcutils.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaration-after-statement
pysam/libcutils.c: In function ‘__pyx_pw_5pysam_9libcutils_9_pysam_dispatch’:
pysam/libcutils.c:524:40: warning: ‘__pyx_v_retval’ may be used uninitialized in this function [-Wmaybe-uninitialized]
  524 |   #define PyInt_FromLong               PyLong_FromLong
      |                                        ^~~~~~~~~~~~~~~
pysam/libcutils.c:5972:7: note: ‘__pyx_v_retval’ was declared here
 5972 |   int __pyx_v_retval;
      |       ^~~~~~~~~~~~~~
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/include -I/build/source/samtools -I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/include/python3.8 -c pysam/pysam_util.c -o build/temp.linux-x86_64-3.8/pysam/pysam_util.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaration-after-statement
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1g/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.33.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1g/lib build/temp.linux-x86_64-3.8/pysam/libcutils.o build/temp.linux-x86_64-3.8/pysam/pysam_util.o -L/build/source/pysam -L/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/lib -Lbuild/lib.linux-x86_64-3.8/pysam -Lbuild/lib.linux-x86_64-3.8/pysam -Lbuild/lib.linux-x86_64-3.8/pysam -Lbuild/lib.linux-x86_64-3.8/pysam -L/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/lib -lz -lhts -lchtslib.cpython-38-x86_64-linux-gnu -lcsamtools.cpython-38-x86_64-linux-gnu -lcbcftools.cpython-38-x86_64-linux-gnu -o build/lib.linux-x86_64-3.8/pysam/libcutils.cpython-38-x86_64-linux-gnu.so -Wl,-rpath,$ORIGIN
building 'pysam.libcalignmentfile' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/include -I/build/source/samtools -I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/include/python3.8 -c pysam/libcalignmentfile.c -o build/temp.linux-x86_64-3.8/pysam/libcalignmentfile.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaration-after-statement
pysam/libcalignmentfile.c: In function ‘__pyx_f_5pysam_17libcalignmentfile_14IteratorColumn_cnext’:
pysam/libcalignmentfile.c:30113:127: warning: passing argument 5 of ‘bam_mplp_auto’ from incompatible pointer type [-Wincompatible-pointer-types]
30113 |   __pyx_v_ret = bam_mplp_auto(__pyx_v_self->pileup_iter, (&__pyx_v_self->tid), (&__pyx_v_self->pos), (&__pyx_v_self->n_plp), (&__pyx_v_self->plp));
      |                                                                                                                              ~^~~~~~~~~~~~~~~~~~~
      |                                                                                                                               |
      |                                                                                                                               bam_pileup1_t ** {aka struct bam_pileup1_t **}
In file included from pysam/htslib_util.h:4,
                 from pysam/libcalignmentfile.c:616:
/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11/include/htslib/sam.h:1939:96: note: expected ‘const bam_pileup1_t **’ {aka ‘const struct bam_pileup1_t **’} but argument is of type ‘bam_pileup1_t **’ {aka ‘struct bam_pileup1_t **’}
 1939 |     int bam_mplp_auto(bam_mplp_t iter, int *_tid, int *_pos, int *n_plp, const bam_pileup1_t **plp);
      |                                                                          ~~~~~~~~~~~~~~~~~~~~~~^~
```

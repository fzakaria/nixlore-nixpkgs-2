From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Mon, 18 Oct 2021 07:05:20 +0000
Message-ID: <142012.c945425469@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945425469
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shortlog between 2.35.1 and 2.35.2 is quite short:

```
2020-11-05 	Alex Coplan	aarch64: Add support for Neoverse N2 CPU 	commit | commitdiff | tree
2020-10-22 	Srinath Parvathaneni	arm: Fix the wrong error message string for mve vldr... 	commit | commitdiff | tree
2020-10-09 	Alex Coplan	arm: Add support for Neoverse N2 CPU 	commit | commitdiff | tree
2020-10-09 	Alan Modra	[GOLD] Power10 segv due to wild r2 	commit | commitdiff | tree
2020-10-09 	Alan Modra	[GOLD] internal error in relocate, at powerpc.cc:10473 	commit | commitdiff | tree
2020-10-09 	Alex Coplan	arm: Add support for Neoverse V1 CPU 	commit | commitdiff | tree
2020-10-08 	H.J. Lu	gold: Update testsuite/split_[i386|x32|x86_64].sh 	commit | commitdiff | tree
2020-10-08 	Alan Modra	[GOLD] Increase --split-stack-adjust-size 	commit | commitdiff | tree
2020-10-07 	H.J. Lu	x86: Update register operand check for AddrPrefixOpReg 	commit | commitdiff | tree
2020-10-07 	H.J. Lu	x86: Check register operand for AddrPrefixOpReg 	commit | commitdiff | tree
2020-10-07 	Jan Beulich	Revert "x86: Don't display eiz with no scale" 	commit | commitdiff | tree
2020-10-07 	H.J. Lu	x86: Update GNU property tests 	commit | commitdiff | tree
2020-10-07 	H.J. Lu	x86: Properly merge -z ibt and -z shstk 	commit | commitdiff | tree
2020-10-06 	Alex Coplan	aarch64: Fix bogus type punning in parse_barrier()... 	commit | commitdiff | tree
2020-10-02 	Alex Coplan	aarch64: Add support for Neoverse V1 CPU 	commit | commitdiff | tree
2020-09-28 	Alan Modra	Re: PR26656, power10 libstdc++.so segfault in __cxxabiv... 	commit | commitdiff | tree
2020-09-26 	Alan Modra	[GOLD] PPC64_OPT_LOCALENTRY is incompatible with tail... 	commit | commitdiff | tree
2020-09-26 	Alan Modra	PPC64_OPT_LOCALENTRY is incompatible with tail calls 	commit | commitdiff | tree
2020-09-24 	Nick Clifton	Import patch from mainline to fix decoding DWARF inform... 	commit | commitdiff | tree
2020-09-24 	Alan Modra	[GOLD] PowerPC64 __tls_get_addr_opt stub 	commit | commitdiff | tree
2020-09-24 	Alan Modra	[GOLD] Power10 stub selection 	commit | commitdiff | tree
2020-09-24 	Alan Modra	PR26656, power10 libstdc++.so segfault in __cxxabiv1... 	commit | commitdiff | tree
2020-09-24 	Alan Modra	PR26655, Power10 libstdc++.so R_PPC64_NONE dynamic... 	commit | commitdiff | tree
2020-09-24 	Alan Modra	Correct vcmpsq, vcmpuq and xvtlsbb BF field 	commit | commitdiff | tree
2020-09-24 	Alan Modra	PowerPC64 --no-pcrel-optimize 	commit | commitdiff | tree
2020-09-24 	Alan Modra	Implement missing powerpc mtspr and mfspr extended... 	commit | commitdiff | tree
2020-09-24 	Alan Modra	Implement missing powerpc extended mnemonics 	commit | commitdiff | tree
2020-09-24 	Alan Modra	Prioritise mtfprd and mtvrd over mtvsrd in PowerPC... 	commit | commitdiff | tree
2020-09-24 	Alan Modra	Error on lmw, lswi and related PowerPC insns when LE 	commit | commitdiff | tree
2020-09-19 	Nick Clifton	Reset development back to true 	commit | commitdiff | tree
2020-09-19 	Nick Clifton	2.35.1 point release binutils-2_35_1 	commit | commitdiff | tree
```

https://sourceware.org/git/?p=binutils-gdb.git;a=shortlog;h=refs/tags/binutils-2_35_2;pg=1

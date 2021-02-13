From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] e2fsprogs,yosys,verilog: mark broken on darwin; ranger: cleanup stale substituteInPlace; pythonPackages.img2pdf: Disable tests; thefuck: Fix tests
Date: Sat, 13 Feb 2021 01:33:32 +0000
Message-ID: <112950.c778540289@nixpkgs.nixlore.dev>
In-Reply-To: <112950@nixpkgs.nixlore.dev>
References: <112950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112950#issuecomment-778540289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112950` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

17 packages marked as broken and skipped:

- glasgow
- mcy
- python37Packages.glasgow
- python37Packages.nmigen
- python37Packages.nmigen-boards
- python37Packages.nmigen-soc
- python38Packages.glasgow
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.glasgow
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- symbiyosys
- yosys
- yosys-bluespec

  3 packages failed to build and are new build failures:

- python37Packages.cocotb: log https://termbin.com/c91x <https://termbin.com/c91x>
- python38Packages.cocotb: log https://termbin.com/xya5 <https://termbin.com/xya5>
- python39Packages.cocotb: log https://termbin.com/npzx <https://termbin.com/npzx>

6 packages built:

- img2pdf (python38Packages.img2pdf)
- python37Packages.img2pdf
- python39Packages.img2pdf
- ranger
- thefuck
- verilog

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.cocotb:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.deprecations'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.sim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.activehdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.cvc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ghdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.icarus'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ius'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.modelsim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.questa'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.riviera'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.vcs'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.xcelium'
substituteStream(): WARNING: pattern '-Werror' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.cocotb:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.deprecations'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.sim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.activehdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.cvc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ghdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.icarus'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ius'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.modelsim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.questa'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.riviera'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.vcs'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.xcelium'
substituteStream(): WARNING: pattern '-Werror' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.cocotb:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.deprecations'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/Makefile.sim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.activehdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.cvc'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ghdl'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.icarus'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.ius'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.modelsim'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.questa'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.riviera'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.vcs'
substituteStream(): WARNING: pattern 'shell which' doesn't match anything in file 'cocotb/share/makefiles/simulators/Makefile.xcelium'
substituteStream(): WARNING: pattern '-Werror' doesn't match anything in file 'cocotb/share/makefiles/Makefile.inc'
```
Please check the offending substituteInPlace for typos or changes in source.

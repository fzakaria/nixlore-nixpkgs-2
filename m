From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.acpi_call: 2020-04-07 -> 1.2.1
Date: Mon, 15 Mar 2021 13:45:38 +0000
Message-ID: <116410.c799431882@nixpkgs.nixlore.dev>
In-Reply-To: <116410@nixpkgs.nixlore.dev>
References: <116410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116410#issuecomment-799431882
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116410` at 9caa5abe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.acpi_call
- linuxPackages_hardkernel_4_14.acpi_call
- linuxPackages_hardkernel_latest.acpi_call
- linuxPackages_latest-libre.acpi_call

  16 packages built successfully:

- linuxPackages.acpi_call <https://gist.github.com/709b5c0d14117cc8af6232f8d49ba284> (linuxPackages_5_4.acpi_call)
- linuxPackages_4_14.acpi_call <https://gist.github.com/379d0072d38d7d4f5f49ccaf40d242dc>
- linuxPackages_4_19.acpi_call <https://gist.github.com/e8ebf0b5c7f68062574778f481cc6ee3>
- linuxPackages_4_4.acpi_call <https://gist.github.com/e91f9b5d30cc1a6058017a59fcb92b0f>
- linuxPackages_4_9.acpi_call <https://gist.github.com/1808818a0cfaa212df0b84714bc864b6>
- linuxPackages_5_10.acpi_call <https://gist.github.com/fde985aad2acb7e32ef10bca24d5f4de>
- linuxPackages_5_11.acpi_call <https://gist.github.com/5e70695e69e92b0ccbda1b39804a33b0> (linuxPackages_latest.acpi_call)
- linuxPackages_hardened.acpi_call <https://gist.github.com/31b617a32a240367c5901118a5600176>
- linuxPackages_latest_hardened.acpi_call <https://gist.github.com/a971935c1cf9e134b37ef213b1587e91>
- linuxPackages_latest_xen_dom0.acpi_call <https://gist.github.com/dfa2dcfd3b4463c5df12e3fac115fa8b>
- linuxPackages_latest_xen_dom0_hardened.acpi_call <https://gist.github.com/a529881a4efc137dde5570498f503091>
- linuxPackages_lqx.acpi_call <https://gist.github.com/4d4b0bd8ef1589d332001bce3eeb1554>
- linuxPackages_testing_bcachefs.acpi_call <https://gist.github.com/bfbce767bd0104ddf4a49e55df2aadf7>
- linuxPackages_xen_dom0.acpi_call <https://gist.github.com/09ca1f2e6ac3ef98d668afe62ac8d167>
- linuxPackages_xen_dom0_hardened.acpi_call <https://gist.github.com/1a6e368c97b977646067ed5cd8294b84>
- linuxPackages_zen.acpi_call <https://gist.github.com/dcb55fa017fd10237aed4d6704e0e7de>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/acpi-call/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116410` at 9caa5abe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.acpi_call
- linuxPackages_hardkernel_4_14.acpi_call
- linuxPackages_hardkernel_latest.acpi_call
- linuxPackages_latest-libre.acpi_call
- linuxPackages_testing_bcachefs.acpi_call

  2 packages failed to build (new failures):

- linuxPackages_4_4.acpi_call <https://gist.github.com/9c5e8ee6e8b716103aff1692d137621c>
- linuxPackages_4_9.acpi_call <https://gist.github.com/048566fffc688cd816b77bc45387184e>

  9 packages built successfully:

- linuxPackages.acpi_call <https://gist.github.com/98a66505365d054fb89f55e9b0ef3fb7> (linuxPackages_5_4.acpi_call ,linuxPackages_xen_dom0.acpi_call)
- linuxPackages_4_14.acpi_call <https://gist.github.com/8945e18022c36af78172197f569b2991>
- linuxPackages_4_19.acpi_call <https://gist.github.com/ea92f656272956dbbd424ae506ffa285>
- linuxPackages_5_10.acpi_call <https://gist.github.com/8120d5690bfee26195bb2f5535fdd26d>
- linuxPackages_5_11.acpi_call <https://gist.github.com/876cd90e2d0ca009d659e6101a7b2f88> (linuxPackages_latest.acpi_call ,linuxPackages_latest_xen_dom0.acpi_call)
- linuxPackages_hardened.acpi_call <https://gist.github.com/7362a4c52c6793aebffc656fb9e91fa0> (linuxPackages_xen_dom0_hardened.acpi_call)
- linuxPackages_latest_hardened.acpi_call <https://gist.github.com/911060924c4d5866fe5e726726be20a7> (linuxPackages_latest_xen_dom0_hardened.acpi_call)
- linuxPackages_lqx.acpi_call <https://gist.github.com/dba41639a2f645bf20fa25d5ba83909d>
- linuxPackages_zen.acpi_call <https://gist.github.com/c82acc3c86c7bff12dd89ecbf5d77329>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/acpi-call/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```

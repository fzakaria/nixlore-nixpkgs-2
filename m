From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.oci-seccomp-bpf-hook: 1.2.2 -> 1.2.3
Date: Tue, 27 Apr 2021 14:08:54 +0000
Message-ID: <120861.c827636159@nixpkgs.nixlore.dev>
In-Reply-To: <120861@nixpkgs.nixlore.dev>
References: <120861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120861#issuecomment-827636159
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120861` at 1765c300 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xanmod.oci-seccomp-bpf-hook

  7 packages built successfully:

- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_zen.oci-seccomp-bpf-hook

--------

Result of `nixpkgs-review pr 120861` at 1765c300 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.oci-seccomp-bpf-hook

  9 packages built successfully:

- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_zen.oci-seccomp-bpf-hook

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/go-modules/generic/default.nix:210:5:
```
    |
210 |     checkPhase = args.checkPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:220:5:
```
    |
220 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-modules/generic/default.nix:145:5:
```
    |
145 |     buildPhase = args.buildPhase or ''
    |     ^
```

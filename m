From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11-beta: mark broken for linux 5.19
Date: Fri, 12 Aug 2022 18:07:02 +0000
Message-ID: <186321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186321
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Mark `nvidia-x11-beta` broken for `kernel.kernelAtLeast "5.19"`.

###### Things done

Upstream kernel: check for `linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_5_19.nvidia_x11_beta)` in [this comment](https://github.com/NixOS/nixpkgs/pull/186129#issuecomment-1213350686).

Zen's kernels: check for `linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)` in [this comment](https://github.com/NixOS/nixpkgs/pull/186266#issuecomment-1213068737).

Xanmod: check for `linuxPackages_xanmod_latest.nvidia_x11_beta` in [this comment](https://github.com/NixOS/nixpkgs/pull/183994#issuecomment-1202836376)

-----
For some reason, I'm unable to mark @Kiskae for reviewing this...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186321
base-commit: 10b8ec9dd16200ac6dc5ce27ba5a4ada3c8c1eca

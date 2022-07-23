From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxKernel.packages.linux_5_18.nvidia_x11_legacy390: fix build
Date: Sat, 23 Jul 2022 01:26:34 +0000
Message-ID: <182524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182524
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxKernel.packages.linux_5_18.nvidia_x11_legacy390: fix build

(Which is breaking at #182480)

Thanks to @PedroHLC for providing the solution.

There is a patch for 5.19 but I'm not able to generate the hash for `fetchpatch` without building it. So I'm leaving it out, until 5.19 can be built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182524
base-commit: c10f17004fb652f6c53b5c46380c7677290fa738

From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops-1.7 sub-dependency python2.7-Pillow-6.2.2 build fails on macOS
Date: Thu, 09 Jul 2020 23:58:20 +0000
Message-ID: <92818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92818
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated channel and seeing build failures identical to those reported on hydra starting Jun 6:
- latest builds: https://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.pillow.x86_64-darwin#tabs-status
- first broken: https://hydra.nixos.org/build/121487331
- tail of first broken: https://hydra.nixos.org/build/121487331/nixlog/1/tail

Dependency graph here is nixops-1.7.drv -> python2.7-datadog-0.36.0.drv -> python2.7-Pillow-6.2.2.drv

Tagging those involved in the spate of recent pillow issues since neither of the listed maintainers were involved and I assume this is related: @jonringer @FRidh @adisbladis @evanjs @marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92818

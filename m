From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.networking.scripted.macvlan.x86_64-linux blocking nixos-unstable
Date: Thu, 23 Jul 2020 14:41:03 +0000
Message-ID: <93704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93704
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

https://hydra.nixos.org/build/124277976

Bisect indicates e15815e885db42e642ed67527df76bbcc35f3e91 as the likely point of breakage.

cc @basvandijk 

**To Reproduce**

`nix-build nixos/release.nix -A tests.networking.scripted.macvlan.x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93704

From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unifi Controller wants MongoDB 4.2 which was dropped.
Date: Sun, 16 Jul 2023 15:49:57 +0000
Message-ID: <243819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243819
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since #236259, MongoDB 4.2 was dropped.
However, the Unifi Controller still depends on it:
https://github.com/NixOS/nixpkgs/blob/af8279f65fe71ce5a448408034a8c06e2b4b2c66/nixos/modules/services/networking/unifi.nix#L45

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.unifi.enable = true;`
2. BANG

### Expected behavior
Unifi Controller enables and works as expected.

### Additional context
Unifi Controller bundles a stone age MongoDB, 4.2 worked fine however.
I am unsure if later versions work without manually hacking around, but I think more care should've been taken
to ensure it still works.

### Notify maintainers
@pennae - Unifi Controller
@wegank - Author of the 4.2 removal PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243819

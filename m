From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Sat, 12 Feb 2022 18:28:54 +0000
Message-ID: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The GNOME ISO job currently fails bcause it's output exceeds the configured output limit on Hydra: <https://hydra.nixos.org/build/167219646>, eventually preventing nixos-unstable from advancing.

I'm not sure what caused this, ~~presumably the last staging-next rotation~~?

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159612

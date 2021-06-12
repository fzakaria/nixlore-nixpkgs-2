From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kexec images has doubled its size on unstable vs 21.05
Date: Sat, 12 Jun 2021 07:04:45 +0000
Message-ID: <126648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126648
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

https://github.com/nix-community/nixos-images/releases/tag/nixos-unstable

vs 

https://github.com/nix-community/nixos-images/releases/tag/nixos-21.05

from 600mb to 1.2GB. I have not yet looked into why this is the case. @cleverca22 might have an idea.

This is how it is build: https://github.com/nix-community/nixos-generators/blob/master/formats/kexec.nix
https://github.com/nix-community/nixos-images/blob/2f842f70bd1cbf3128abf12f6506c581d519ca19/build-images.sh#L21

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126648

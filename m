From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch-bin: misleading license
Date: Wed, 22 Mar 2023 03:54:02 +0000
Message-ID: <222468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222468
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: python3Packages.torch-bin

https://github.com/NixOS/nixpkgs/blob/5d698290bd8c05f965b0a6600de17ccb6a5156af/pkgs/development/python-modules/torch/bin.nix#L74-L77

It would seem that the license per comment should be `licenses.unfreeRedistributable`.
Switching to that would prevent `allowUnfree = false` users from accidentally fetching the compromised artifacts.
I'm also not sure we want these in hydra cache

CC maintainer @junjihashimoto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222468

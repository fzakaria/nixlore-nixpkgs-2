From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Thu, 12 May 2022 07:37:48 +0000
Message-ID: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This change adds more guest tools to the graphical live installer, to make it nicer to use with the following agents:
- spice (was there previously)
- qemu
- Virtualbox
- VMware
- HyperV
- Xe

This is done to improve the user experience for those who test the NixOS live media in a VM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172668
base-commit: 375ebb0ccf48cd71fc25664090e3748fdd4e1bc9

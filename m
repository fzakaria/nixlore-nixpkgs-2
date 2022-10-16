From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft Intune Portal
Date: Sun, 16 Oct 2022 05:59:31 +0000
Message-ID: <196237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196237
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
App to manage access to corporate apps, data, and resources.

**Metadata**

This requires 3 packages:
- [`intune-portal`](https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/i/intune-portal/intune-portal_1.2210.50_amd64.deb)
- [`msalsdk-dbusclient`](https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/msalsdk-dbusclient/msalsdk-dbusclient_1.0.1_amd64.deb)
- [`microsoft-identity-broker`](https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_1.4.0_amd64.deb)

A nix port currently exists[^1], but needs to be migrated into nixpkgs

* homepage URL: https://learn.microsoft.com/en-gb/mem/intune/user-help/microsoft-intune-app-linux
* source URL: N/A
* license: unfree
* platforms: linux

[^1]: https://github.com/astatide/nixos-intune

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196237

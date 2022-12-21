From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Wed, 21 Dec 2022 12:14:43 +0000
Message-ID: <207095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes https://github.com/NixOS/nixpkgs/pull/178565, addresses https://github.com/NixOS/nixpkgs/issues/178476.

Fixes `linuxKernel.customPackage { inherit (linux_6_1) src version; ... }` failing because `modDirVersion` is set to 6.1 instead of 6.1.0 (although we should probably just get rid of `customPackage`...).

Rendered manual
![Screenshot 2022-12-21 at 13-18-17 NixOS Manual](https://user-images.githubusercontent.com/4323933/208903570-a60171dc-55d1-4e06-8719-69e86e21a0ef.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207095
base-commit: 250a51232c9c74e7ff5f49b0424a094a101e0c26

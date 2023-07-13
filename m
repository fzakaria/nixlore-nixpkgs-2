From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nixosTests.plymouth
Date: Thu, 13 Jul 2023 16:57:22 +0000
Message-ID: <243305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243305
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.plymouth.enable` should have a NixOS VM test. I think we can set `boot.plymouth.logo` to an image with text then use the NixOS VM tests driver's OCR functionality to check if the functionality is working correctly.

cc. @lilyinstarlight

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243305

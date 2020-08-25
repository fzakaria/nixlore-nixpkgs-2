From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qtdeclarative: revert "Patch for scrollbar regression"
Date: Tue, 25 Aug 2020 07:42:19 +0000
Message-ID: <96248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96248
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5530043208f0bef7. The change breaks the build of
qtquickcontrols. Fixes https://github.com/NixOS/nixpkgs/issues/96159.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96248
base-commit: 25e1ebbe0f3a6e9e0f4b9f1a80007c65b0942900

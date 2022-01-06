From: "paulsmith" <paulsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Thu, 06 Jan 2022 01:01:50 +0000
Message-ID: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install Parallel Tools updated for version 17 of Parallels for macOS. This
fixes clipboard sharing, so that copy and paste works between the host
macOS and the guest NixOS VM. Support for guests on M1 Apple Silicon-based
Macs (aarch64-linux) is also added.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153665
base-commit: 0c8b2ce6c023e664d341e62d7f5cf4616a7e352d

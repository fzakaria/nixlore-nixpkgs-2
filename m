From: "brettmilford" <brettmilford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud module nginx config wrong on arm64
Date: Thu, 28 Sep 2023 02:09:51 +0000
Message-ID: <257750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257750
X-GitHub-Login: brettmilford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line: 
https://github.com/NixOS/nixpkgs/blob/c9ac6ec01314e8ff2669bd723bfb98bb072723b4/nixos/modules/services/web-apps/nextcloud.nix#L1144C125-L1144C142

Should read `richdocumentscode_arm64` on arm64 builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257750

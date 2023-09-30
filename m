From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/test-driver: add shell.nix
Date: Sat, 30 Sep 2023 08:34:33 +0000
Message-ID: <258165.patch.d74655726016@nixpkgs.nixlore.dev>
In-Reply-To: <258165@nixpkgs.nixlore.dev>
References: <258165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258165/commits/d7465572601648cadf292b23baf962afc0b0760a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this useful for local development
---
 nixos/lib/test-driver/shell.nix | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 nixos/lib/test-driver/shell.nix

diff --git a/nixos/lib/test-driver/shell.nix b/nixos/lib/test-driver/shell.nix
new file mode 100644
index 000000000000..367bbad556c0
--- /dev/null
+++ b/nixos/lib/test-driver/shell.nix
@@ -0,0 +1,2 @@
+with import ../../.. {};
+pkgs.callPackage ./default.nix {}

From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] default-crate-overrides.nix: import pango
Date: Sat, 10 Sep 2022 01:59:56 +0000
Message-ID: <190604.patch.0178e4ae5667@nixpkgs.nixlore.dev>
In-Reply-To: <190604@nixpkgs.nixlore.dev>
References: <190604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190604/commits/0178e4ae5667e883f7931666a3cb7a97a7041d6c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f6383af44e82..c7297436b2c1 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -22,6 +22,7 @@
 , clang
 , llvmPackages
 , linux-pam
+, pango
 , cmake
 , glib
 , freetype

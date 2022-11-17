From: "Jari Vetoniemi" <jari.vetoniemi@cloudef.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidndk: support aarch64-darwin
Date: Thu, 17 Nov 2022 09:21:42 +0000
Message-ID: <201609.patch.824a4bc9c15b@nixpkgs.nixlore.dev>
In-Reply-To: <201609@nixpkgs.nixlore.dev>
References: <201609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201609/commits/824a4bc9c15be1d7c692f1d6608f20a36f75c63e
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 475fe4564eee..ea6ad64ee54f 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -17,6 +17,9 @@ let
     x86_64-apple-darwin = {
       double = "darwin-x86_64";
     };
+    aarch64-apple-darwin = {
+      double = "darwin-aarch64";
+    };
     x86_64-unknown-linux-gnu = {
       double = "linux-x86_64";
     };

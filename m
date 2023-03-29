From: "one-one" <ryan@styra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: v0.48.0 -> v0.50.2
Date: Wed, 29 Mar 2023 17:55:45 +0000
Message-ID: <223780.patch.cc787bb2342b@nixpkgs.nixlore.dev>
In-Reply-To: <223780@nixpkgs.nixlore.dev>
References: <223780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223780/commits/cc787bb2342b18ef6f89521ef343c64e8952d80d
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-policy-agent/opa/compare/v0.48.0...v0.50.2

Changelog: https://github.com/open-policy-agent/opa/blob/v0.50.2/CHANGELOG.md
---
 pkgs/development/tools/open-policy-agent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
index 530d349303c7..2835e19876e9 100644
--- a/pkgs/development/tools/open-policy-agent/default.nix
+++ b/pkgs/development/tools/open-policy-agent/default.nix
@@ -11,13 +11,13 @@ assert enableWasmEval && stdenv.isDarwin -> builtins.throw "building with wasm o
 
 buildGoModule rec {
   pname = "open-policy-agent";
-  version = "0.48.0";
+  version = "0.50.2";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa";
     rev = "v${version}";
-    hash = "sha256-//xwk5T477Ae61MqZCrj8VcG23mqrP04/VVuUwtxyio=";
+    hash = "sha256-xoU6S8tQaJgJnF+zLWEhgoznwMY1orE/0QI9KAqr0Gk=";
   };
   vendorHash = null;
 

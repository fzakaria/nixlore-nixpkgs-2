From: "Ryan Grant" <ryan@styra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: v0.50.2 -> v0.51.0
Date: Sun, 02 Apr 2023 22:28:13 +0000
Message-ID: <224409.patch.034e4b471e54@nixpkgs.nixlore.dev>
In-Reply-To: <224409@nixpkgs.nixlore.dev>
References: <224409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224409/commits/034e4b471e54f9c338511f5504be5424e71d808a
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-policy-agent/opa/compare/v0.50.2...v0.51.0

Changelog: https://github.com/open-policy-agent/opa/blob/v0.51.0/CHANGELOG.md
---
 pkgs/development/tools/open-policy-agent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
index 2835e19876e9..1004618857de 100644
--- a/pkgs/development/tools/open-policy-agent/default.nix
+++ b/pkgs/development/tools/open-policy-agent/default.nix
@@ -11,13 +11,13 @@ assert enableWasmEval && stdenv.isDarwin -> builtins.throw "building with wasm o
 
 buildGoModule rec {
   pname = "open-policy-agent";
-  version = "0.50.2";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa";
     rev = "v${version}";
-    hash = "sha256-xoU6S8tQaJgJnF+zLWEhgoznwMY1orE/0QI9KAqr0Gk=";
+    hash = "sha256-vyz0mmbM9zD1NLmMFGb5rQJAokgS+Equljd3okoJ7WE=";
   };
   vendorHash = null;
 

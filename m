From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.27-14824-ad3e740c0 -> 0.0.27-14840-842edbcbe
Date: Wed, 29 Mar 2023 14:37:28 +0000
Message-ID: <223758.patch.f54622faa042@nixpkgs.nixlore.dev>
In-Reply-To: <223758@nixpkgs.nixlore.dev>
References: <223758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223758/commits/f54622faa042735baceb1ff524f64a680b46332a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index 22b0bd26f3a4..6d62db43949e 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "14824-ad3e740c0";
-  rpcs3Version = "0.0.27-14824-ad3e740c0";
-  rpcs3Revision = "ad3e740c0921c18a832fd4b0401f965a28a58c97";
-  rpcs3Sha256 = "0j9zi45z4xiam8frqs3b9xcjdw2gmqj34p8cv5w7sizr6sj09srp";
+  rpcs3GitVersion = "14840-842edbcbe";
+  rpcs3Version = "0.0.27-14840-842edbcbe";
+  rpcs3Revision = "842edbcbe795941981993c667c2d8a866126b5b0";
+  rpcs3Sha256 = "1al4dx93f02k56k62dxjqqb46cwg0nkpjax1xnjc8v3bx4gsp6f6";
 
   ittapi = fetchFromGitHub {
     owner = "intel";

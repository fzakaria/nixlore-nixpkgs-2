From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cocoapods: add meta.mainProgram
Date: Tue, 29 Mar 2022 01:40:34 +0000
Message-ID: <166170.patch.a48d78cb66d8@nixpkgs.nixlore.dev>
In-Reply-To: <166170@nixpkgs.nixlore.dev>
References: <166170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166170/commits/a48d78cb66d86458efe2b34fa94a02345d9b7c12
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cocoapods/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/cocoapods/default.nix b/pkgs/development/tools/cocoapods/default.nix
index 8559ff5c74ca..54411fc01586 100644
--- a/pkgs/development/tools/cocoapods/default.nix
+++ b/pkgs/development/tools/cocoapods/default.nix
@@ -21,5 +21,6 @@ bundlerApp {
       peterromfeldhk
       lilyball
     ];
+    mainProgram = "pod";
   };
 }

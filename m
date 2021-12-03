From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] nixos/activation-script: Declare dependencies
Date: Fri, 03 Dec 2021 16:06:49 +0000
Message-ID: <148456.patch.cc748856af6c@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/cc748856af6ce75af0ab802451f9980e4d327eca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/activation-script.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 7c53d5f87164..d35df203b068 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -103,6 +103,8 @@ in
 
 {
 
+  imports = [ ./top-level.nix ];
+
   ###### interface
 
   options = {

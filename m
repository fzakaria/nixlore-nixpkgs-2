From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomic-swap: 0.4.0 -> 0.4.1
Date: Mon, 03 Jul 2023 02:27:57 +0000
Message-ID: <241204.patch.68f9062ed9a0@nixpkgs.nixlore.dev>
In-Reply-To: <241204@nixpkgs.nixlore.dev>
References: <241204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241204/commits/68f9062ed9a056b51dcd075733ba987540f59c48
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/atomic-swap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/atomic-swap/default.nix b/pkgs/applications/blockchains/atomic-swap/default.nix
index 3e8ebcc947a9..dd0b3ef28802 100644
--- a/pkgs/applications/blockchains/atomic-swap/default.nix
+++ b/pkgs/applications/blockchains/atomic-swap/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "atomic-swap";
-  version = "0.4.0";
+  version = "0.4.1";
 in
 buildGoModule {
   inherit pname version;
@@ -11,10 +11,10 @@ buildGoModule {
     owner = "AthanorLabs";
     repo = "atomic-swap";
     rev = "v${version}";
-    hash = "sha256-wVLufTC7WcRELhzebzLgIUvIWklEY+8/C41FluPkya0=";
+    hash = "sha256-CYqYRYLMfvPX8TqyFSRg4ookeIfYGc0HDzu/Ip9Ecsg=";
   };
 
-  vendorSha256 = "sha256-igHuklt76r7MDxz8TAaFgFdQS7L3DJkMYarAMNVYTC4=";
+  vendorHash = "sha256-igHuklt76r7MDxz8TAaFgFdQS7L3DJkMYarAMNVYTC4=";
 
   subPackages = [
     "cmd/swapcli"

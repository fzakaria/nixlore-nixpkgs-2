From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add iog
Date: Mon, 09 Aug 2021 06:14:02 +0000
Message-ID: <133223.patch.9c8f2c571bd3@nixpkgs.nixlore.dev>
In-Reply-To: <133223@nixpkgs.nixlore.dev>
References: <133223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133223/commits/9c8f2c571bd3f49f990ab37119fc40cab0b73dc3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 385f16ce1ece..a86af02d2357 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -132,6 +132,17 @@ with lib.maintainers; {
     scope = "Maintain the Home Assistant ecosystem";
   };
 
+  iog = {
+    members = [
+      cleverca22
+      disassembler
+      jonringer
+      maveru
+      nrdxp
+    ];
+    scope = "Input-Output Global employees, which maintain critical software";
+  };
+
   jitsi = {
     members = [
       petabyteboy

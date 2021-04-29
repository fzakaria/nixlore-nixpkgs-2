From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers/teams: add gcc
Date: Thu, 29 Apr 2021 08:07:41 +0000
Message-ID: <121135.patch.d9b59212d530@nixpkgs.nixlore.dev>
In-Reply-To: <121135@nixpkgs.nixlore.dev>
References: <121135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135/commits/d9b59212d530c0f5fed476f7595080c149433fcf
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0e2baa9e7587..86bc0e69ed54 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -78,6 +78,13 @@ with lib.maintainers; {
     scope = "Maintain Freedesktop.org packages for graphical desktop.";
   };
 
+  gcc = {
+    members = [
+      synthetica
+    ];
+    scope = "Maitain GCC (GNU Compiler Collection) compilers";
+  };
+
   golang = {
     members = [
       c00w

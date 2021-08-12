From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] pkgs/sidequest: include version in store path
Date: Thu, 12 Aug 2021 06:40:22 +0000
Message-ID: <133591.patch.bc00578d9a4f@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/bc00578d9a4f7127008e648622b77ae4d4c7328e
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sidequest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sidequest/default.nix b/pkgs/applications/misc/sidequest/default.nix
index c83cd7726591..c92f9822661e 100644
--- a/pkgs/applications/misc/sidequest/default.nix
+++ b/pkgs/applications/misc/sidequest/default.nix
@@ -39,7 +39,7 @@
       '';
     };
   in buildFHSUserEnv {
-    name = "SideQuest";
+    name = sidequest.name;
 
     passthru = {
       inherit pname version;

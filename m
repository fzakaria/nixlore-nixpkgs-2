From: "Victor Luft" <victor@luft.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-merge: 2047 -> 2056
Date: Wed, 05 May 2021 13:38:34 +0000
Message-ID: <121803.patch.b32f22110cd0@nixpkgs.nixlore.dev>
In-Reply-To: <121803@nixpkgs.nixlore.dev>
References: <121803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121803/commits/b32f22110cd08354b6212840462077abb95de867
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/sublime-merge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/default.nix b/pkgs/applications/version-management/sublime-merge/default.nix
index d55009c4ec8b..33716a48fb08 100644
--- a/pkgs/applications/version-management/sublime-merge/default.nix
+++ b/pkgs/applications/version-management/sublime-merge/default.nix
@@ -4,8 +4,8 @@ let
   common = opts: callPackage (import ./common.nix opts);
 in {
   sublime-merge = common {
-    buildVersion = "2047";
-    sha256 = "03a0whifhx9py25l96xpqhb4p6hi9qmnrk2bxz6gh02sinsp3mia";
+    buildVersion = "2056";
+    sha256 = "08472214kazx9fdw7y8gy0bp63mqxcpa79myn2w95wdp0mrlr119";
   } {};
 
   sublime-merge-dev = common {

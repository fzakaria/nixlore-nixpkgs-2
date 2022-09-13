From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tea: 0.8.0 -> 0.9.0
Date: Tue, 13 Sep 2022 20:09:38 +0000
Message-ID: <191108.patch.3e3e699c2aaa@nixpkgs.nixlore.dev>
In-Reply-To: <191108@nixpkgs.nixlore.dev>
References: <191108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191108/commits/3e3e699c2aaa44526ed93ffef6a8b008659f8d4d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tea/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tea/default.nix b/pkgs/tools/misc/tea/default.nix
index 5ff739c46ba5..cc68fa7c55fd 100644
--- a/pkgs/tools/misc/tea/default.nix
+++ b/pkgs/tools/misc/tea/default.nix
@@ -2,22 +2,22 @@
 
 buildGoModule rec {
   pname = "tea";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "tea";
     rev = "v${version}";
-    sha256 = "sha256-LtLel6JfmYr2Zu7g7oBjAqDcl5y7tJL3XGL7gw+kHxU=";
+    sha256 = "sha256-Bvee8m/BXvPtaaD8xjVg9qzorO0ln6xHP1upPgWoD+A=";
   };
 
-  vendorSha256 = null;
+  vendorSha256 = "sha256-nb0lQEAaIYlGpodFQLhMk/24DmTgg5K3zQ4s/XY+Z1w=";
 
   meta = with lib; {
     description = "Gitea official CLI client";
     homepage    = "https://gitea.com/gitea/tea";
     license     = licenses.mit;
-    maintainers = [ maintainers.j4m3s ];
+    maintainers = with maintainers; [ j4m3s techknowlogick ];
   };
 }

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghauri: fix typo in rev
Date: Fri, 28 Apr 2023 23:13:48 +0000
Message-ID: <228818.patch.802365a116a0@nixpkgs.nixlore.dev>
In-Reply-To: <228818@nixpkgs.nixlore.dev>
References: <228818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228818/commits/802365a116a008e743d2662fca3e9153a24e3779
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghauri/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghauri/default.nix b/pkgs/tools/security/ghauri/default.nix
index 92f1e9e1b0bc..fb230dc68d27 100644
--- a/pkgs/tools/security/ghauri/default.nix
+++ b/pkgs/tools/security/ghauri/default.nix
@@ -11,7 +11,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "r0oth3x49";
     repo = "ghauri";
-    rev = "refs7tags/${version}";
+    rev = "refs/tags/${version}";
     hash = "sha256-WEWiWu8U7DmRjj42BEBXA3CHTyJh2Apz59ImFrmQXEk=";
   };
 

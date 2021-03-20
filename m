From: "Mihalis Rasoulis" <rassmike@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Fix passage:src.repo value
Date: Sat, 20 Mar 2021 01:08:29 +0000
Message-ID: <117000.patch.b6188a95e4e2@nixpkgs.nixlore.dev>
In-Reply-To: <117000@nixpkgs.nixlore.dev>
References: <117000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117000/commits/b6188a95e4e28991f68b36c6135f1db48c346259
X-GitHub-Login: rassmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index 62fc1375fb29..076251c27fb0 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -6,7 +6,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromSourcehut {
     owner = "~gpanders";
-    repo = "passage";
+    repo = pname;
     rev = "9bddfe8e03b39ceccfa736e88924d3b4cb59748f";
     sha256 = "1vdl02aqxb66nniwgsafq45b1xb53jqsprs7n0liry4gh639rc81";
   };

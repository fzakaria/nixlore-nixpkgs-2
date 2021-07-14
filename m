From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] afetch: added second maintainer
Date: Wed, 14 Jul 2021 15:20:23 +0000
Message-ID: <130197.patch.330ffc1a2a58@nixpkgs.nixlore.dev>
In-Reply-To: <130197@nixpkgs.nixlore.dev>
References: <130197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130197/commits/330ffc1a2a580d716eec11773a2f9817c02bc83a
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/afetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/afetch/default.nix b/pkgs/tools/misc/afetch/default.nix
index 43ed3b8cfcfd..aea2ff1ff2b9 100644
--- a/pkgs/tools/misc/afetch/default.nix
+++ b/pkgs/tools/misc/afetch/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "A fetch program written in C";
     homepage = "https://github.com/13-CF/afetch";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
+    maintainers = with maintainers; [ dan4ik605743 jk ];
     platforms = platforms.linux;
   };
 }

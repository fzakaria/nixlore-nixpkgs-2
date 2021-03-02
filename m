From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-repo/default.nix
Date: Tue, 02 Mar 2021 12:14:30 +0000
Message-ID: <114835.patch.e7e490113371@nixpkgs.nixlore.dev>
In-Reply-To: <114835@nixpkgs.nixlore.dev>
References: <114835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114835/commits/e7e490113371ef1679ccccd71185d641e5ada39b
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-repo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
index 0c56f62c2a90..72f6d67c2f1d 100644
--- a/pkgs/applications/version-management/git-repo/default.nix
+++ b/pkgs/applications/version-management/git-repo/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://android.googlesource.com/tools/repo";
     license = licenses.asl20;
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }

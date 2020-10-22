From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] k4dirstat: use libsForQt512
Date: Thu, 22 Oct 2020 19:23:33 +0000
Message-ID: <101411.patch.e6ceceeb9162@nixpkgs.nixlore.dev>
In-Reply-To: <101411@nixpkgs.nixlore.dev>
References: <101411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101411/commits/e6ceceeb9162a15f7f7e6ffa429e5fecbabbb33a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80e1710f5a3b..aff0ee248b72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21622,7 +21622,7 @@ in
 
   okteta = libsForQt512.callPackage ../applications/editors/okteta { };
 
-  k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
+  k4dirstat = libsForQt512.callPackage ../applications/misc/k4dirstat { };
 
   kdeconnect = libsForQt512.callPackage ../applications/misc/kdeconnect { };
 

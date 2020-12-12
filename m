From: "timput" <tim@timput.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: qt5.14 -> qt5
Date: Sat, 12 Dec 2020 18:52:50 +0000
Message-ID: <106777.patch.f5005f868224@nixpkgs.nixlore.dev>
In-Reply-To: <106777@nixpkgs.nixlore.dev>
References: <106777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106777/commits/f5005f86822431099583a4bca9e1f36b09d624bd
X-GitHub-Login: TimPut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e9cfe3dfaa4..b7661a9b303e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5126,7 +5126,7 @@ in
 
   ksmoothdock = libsForQt514.callPackage ../applications/misc/ksmoothdock { };
 
-  kstars = libsForQt514.callPackage ../applications/science/astronomy/kstars { };
+  kstars = libsForQt5.callPackage ../applications/science/astronomy/kstars { };
 
   kytea = callPackage ../tools/text/kytea { };
 

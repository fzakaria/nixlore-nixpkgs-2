From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost17x: 1.75 -> 1.77
Date: Sat, 27 Nov 2021 16:59:13 +0000
Message-ID: <147611.patch.cad434bcad60@nixpkgs.nixlore.dev>
In-Reply-To: <147611@nixpkgs.nixlore.dev>
References: <147611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147611/commits/cad434bcad60f286981a8592d52b9ad60b642568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba8ee302cf23..df9f2ff870cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15775,7 +15775,7 @@ with pkgs;
 
   boost15x = boost159;
   boost16x = boost169;
-  boost17x = boost175;
+  boost17x = boost177;
   boost = boost16x;
 
   boost_process = callPackage ../development/libraries/boost-process { };

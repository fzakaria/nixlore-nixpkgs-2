From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: 1.7.9 -> 1.8.2
Date: Sun, 23 Apr 2023 18:54:39 +0000
Message-ID: <227860.patch.153e0a2abfa6@nixpkgs.nixlore.dev>
In-Reply-To: <227860@nixpkgs.nixlore.dev>
References: <227860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227860/commits/153e0a2abfa6956f3a30f5cba94fee0b3bc513b6
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6015e93fe927..e2c023a5b05d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19534,7 +19534,7 @@ with pkgs;
   boost16x = boost169;
   boost17x = boost179;
   boost18x = boost182;
-  boost = boost17x;
+  boost = boost18x;
 
   boost_process = callPackage ../development/libraries/boost-process { };
 

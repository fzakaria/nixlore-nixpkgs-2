From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] called package yarsi
Date: Sat, 22 Apr 2023 11:35:08 +0000
Message-ID: <227597.patch.6f5d5c0be395@nixpkgs.nixlore.dev>
In-Reply-To: <227597@nixpkgs.nixlore.dev>
References: <227597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227597/commits/6f5d5c0be3950cc28a055bbb2c1f0c2b4d9fb700
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 909612e042c1..0f8aaa139da8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40060,4 +40060,6 @@ with pkgs;
   zf = callPackage ../tools/misc/zf { };
 
   isolate = callPackage ../tools/security/isolate { };
+  
+  yarsi = callPackage ../tools/misc/yarsi { };
 }

From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/46] ndn-tools: pin to openssl_1_1
Date: Sat, 10 Sep 2022 12:21:51 +0000
Message-ID: <190667.patch.cfca6eb1d995@nixpkgs.nixlore.dev>
In-Reply-To: <190667@nixpkgs.nixlore.dev>
References: <190667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190667/commits/cfca6eb1d995587684e5c47526617f89148c038c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8380d06474b4..43c8208368e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17706,7 +17706,9 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
-  ndn-tools = callPackage ../tools/networking/ndn-tools { };
+  ndn-tools = callPackage ../tools/networking/ndn-tools {
+    openssl = openssl_1_1;
+  };
 
   nfd = callPackage ../servers/nfd { };
 

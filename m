From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/59] libcoap: use autoconf 2.69
Date: Fri, 11 Dec 2020 14:39:51 +0000
Message-ID: <106663.patch.d7f71a57eccd@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663/commits/d7f71a57eccd2fe36ddded3185bd59819844d141
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90e693430c11..acf0dc218dad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5172,7 +5172,9 @@ in
 
   libcloudproviders = callPackage ../development/libraries/libcloudproviders { };
 
-  libcoap = callPackage ../applications/networking/libcoap {};
+  libcoap = callPackage ../applications/networking/libcoap {
+    autoconf = autoconf269;
+  };
 
   libcryptui = callPackage ../development/libraries/libcryptui { };
 

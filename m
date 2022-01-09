From: "Yuu Yin" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] swt-jdk8-gtk3: init
Date: Sun, 09 Jan 2022 21:23:18 +0000
Message-ID: <154188.patch.06546eeccfc7@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188/commits/06546eeccfc7dcd0ff47095779693b1895134cae
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9d562e4232d..ea0289ca7a4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23105,6 +23105,11 @@ with pkgs;
     jdk = jdk8;
   };
 
+  swt-jdk8-gtk3 = callPackage ../development/libraries/java/swt {
+    gtk = gtk3;
+    jdk = jdk8;
+  };
+
   ### DEVELOPMENT / LIBRARIES / JAVASCRIPT
 
   yuicompressor = callPackage ../development/tools/yuicompressor { };

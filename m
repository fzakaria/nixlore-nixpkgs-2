From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awesomebump: 5.1 -> 5.1.1
Date: Thu, 18 Jun 2020 13:54:45 +0000
Message-ID: <91040.patch.816386eda576@nixpkgs.nixlore.dev>
In-Reply-To: <91040@nixpkgs.nixlore.dev>
References: <91040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91040/commits/816386eda5767f1536d673bec19d59775f9f798f
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/awesomebump/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
index 4d79f10a9e10..33e1431acee8 100644
--- a/pkgs/applications/graphics/awesomebump/default.nix
+++ b/pkgs/applications/graphics/awesomebump/default.nix
@@ -2,12 +2,12 @@
 
 
 let
-  version = "5.1";
+  version = "5.1.1";
 
   src = fetchgit {
     url = "https://github.com/kmkolasinski/AwesomeBump.git";
-    rev = "Winx32v${version}";
-    sha256 = "1c8b9jki0v8kzkvsvyv7q1w3s7j40br6ph15hh2xi0a1mpwckq56";
+    rev = "Linuxv${version}";
+    sha256 = "0qm9sf6la40qc0872qcx09cfpgdpgmk1k89af2kkn7p2p5bdfrfc";
     fetchSubmodules = true;
   };
 

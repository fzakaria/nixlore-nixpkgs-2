From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat10: 10.0.27 -> 10.1.9
Date: Sat, 20 May 2023 11:30:30 +0000
Message-ID: <233004.patch.9f48f42a8888@nixpkgs.nixlore.dev>
In-Reply-To: <233004@nixpkgs.nixlore.dev>
References: <233004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233004/commits/9f48f42a8888ed982fbfc6ad34eefd8d27829e77
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10.0.x branch is not maintained anymore.

https://tomcat.apache.org/tomcat-10.1-doc/changelog.html
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index eec573b72f66..2233304157ba 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -38,7 +38,7 @@ in {
 
   tomcat10 = common {
     versionMajor = "10";
-    versionMinor = "0.27";
-    sha256 = "sha256-N2atmOdhVrGx88eXOc9Wziq8kn7IWzTeFyFpir/5HLc=";
+    versionMinor = "1.9";
+    sha256 = "sha256-TMM6jPEOaK7IXJk0r8ny3/bvRq5vbNNK29G/LvpYqP8=";
   };
 }

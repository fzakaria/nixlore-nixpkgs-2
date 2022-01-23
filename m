From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegraf: 1.20.4 -> 1.21.2
Date: Sun, 23 Jan 2022 18:21:44 +0000
Message-ID: <156349.patch.ac5d262de12d@nixpkgs.nixlore.dev>
In-Reply-To: <156349@nixpkgs.nixlore.dev>
References: <156349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156349/commits/ac5d262de12dd6b3b70f5b722f6ded0b5107e797
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/telegraf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
index 12b124b78415..88b2009938d4 100644
--- a/pkgs/servers/monitoring/telegraf/default.nix
+++ b/pkgs/servers/monitoring/telegraf/default.nix
@@ -2,7 +2,7 @@
 
 buildGo117Module rec {
   pname = "telegraf";
-  version = "1.20.4";
+  version = "1.21.2";
 
   excludedPackages = "test";
 
@@ -12,10 +12,10 @@ buildGo117Module rec {
     owner = "influxdata";
     repo = "telegraf";
     rev = "v${version}";
-    sha256 = "sha256-AK2KCbwFHeryqdK7iYtKEaP8JYINdX1i42/EHCAGkFk=";
+    sha256 = "sha256-LLVEFpi9qeIg9w3MyFa0FIPIEthiy2s8sl87W+T0pqQ=";
   };
 
-  vendorSha256 = "sha256-35jcieU/EdJ3d4WfYhwXpDNZRrS+DQsWZYp2EoxpKU4";
+  vendorSha256 = "sha256-w9fJjmNvHfsV/o/0+NTTjX4VmzUg8laNHvYHwv0MdOI=";
   proxyVendor = true;
 
   ldflags = [

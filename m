From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mssql-odbc unixODBCDrivers.mssqlodbc: 17.7 -> 17.10
Date: Fri, 21 Oct 2022 23:55:26 +0000
Message-ID: <197140.patch.865dcaa58937@nixpkgs.nixlore.dev>
In-Reply-To: <197140@nixpkgs.nixlore.dev>
References: <197140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197140/commits/865dcaa58937017825a9db749cd864c19c6a55e1
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 1e5149683d4c..f225cb09865e 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -140,12 +140,12 @@
     version = "${versionMajor}.${versionMinor}.${versionAdditional}-1";
 
     versionMajor = "17";
-    versionMinor = "7";
+    versionMinor = "10";
     versionAdditional = "1.1";
 
     src = fetchurl {
-      url = "https://packages.microsoft.com/debian/10/prod/pool/main/m/msodbcsql17/msodbcsql${versionMajor}_${version}_amd64.deb";
-      sha256 = "0vwirnp56jibm3qf0kmi4jnz1w7xfhnsfr8imr0c9hg6av4sk3a6";
+      url = "https://packages.microsoft.com/debian/10/prod/pool/main/m/msodbcsql${versionMajor}/msodbcsql${versionMajor}_${version}_amd64.deb";
+      sha256 = "PFDQX0OlqbtVi+qSNMm7tfLVi9RrGm8L3tW1mAZV+qY=";
     };
 
     nativeBuildInputs = [ dpkg patchelf ];

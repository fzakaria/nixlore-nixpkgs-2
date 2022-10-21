From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mssql-odbc unixODBC: 2.3.9 -> 2.3.11
Date: Fri, 21 Oct 2022 23:55:24 +0000
Message-ID: <197140.patch.9c92c74612c3@nixpkgs.nixlore.dev>
In-Reply-To: <197140@nixpkgs.nixlore.dev>
References: <197140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197140/commits/9c92c74612c36207fa8197491869e1912c06462f
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBC/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/unixODBC/default.nix b/pkgs/development/libraries/unixODBC/default.nix
index 2ab717782e51..2c424157bb41 100644
--- a/pkgs/development/libraries/unixODBC/default.nix
+++ b/pkgs/development/libraries/unixODBC/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "unixODBC";
-  version = "2.3.9";
+  version = "2.3.11";
 
   src = fetchurl {
     urls = [
       "ftp://ftp.unixodbc.org/pub/unixODBC/${pname}-${version}.tar.gz"
       "http://www.unixodbc.org/${pname}-${version}.tar.gz"
     ];
-    sha256 = "sha256-UoM+rD1oHIsMmlpl8uvXRbOpZPII/HSPl35EAVoxsgc=";
+    sha256 = "sha256-2eVcjnEYNH48ZshzOIVtrRUWtJD7fHVsFWKiwmfHO1w=";
   };
 
   configureFlags = [ "--disable-gui" "--sysconfdir=/etc" ];

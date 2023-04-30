From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkSSLCert: update rev
Date: Sun, 30 Apr 2023 14:10:29 +0000
Message-ID: <229127.patch.51b81abf6cee@nixpkgs.nixlore.dev>
In-Reply-To: <229127@nixpkgs.nixlore.dev>
References: <229127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229127/commits/51b81abf6cee5b944945478a5505f47e72245080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios/plugins/check_ssl_cert.nix          | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
index a8dae41864d4..bda2e5a54c13 100644
--- a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
+++ b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
@@ -1,18 +1,18 @@
 { lib
 , stdenv
-, fetchFromGitHub
-, file
-, openssl
-, makeWrapper
-, which
-, curl
 , bc
-, coreutils # date and timeout binary
 , bind # host and dig binary
-, nmap
+, coreutils # date and timeout binary
+, curl
+, fetchFromGitHub
+, file
 , iproute2
+, makeWrapper
 , netcat-gnu
+, nmap
+, openssl
 , python3
+, which
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "matteocorti";
     repo = "check_ssl_cert";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-yigg2C1FkdS/O+GCAkbQhXwARO0583V8MREzVCNsoGA=";
   };
 

From: "Milan" <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-server: 5.6.43-84.3 -> 5.6.49-89.0 (#97923)
Date: Sun, 18 Oct 2020 22:45:54 +0000
Message-ID: <101039.patch.6a5f9b3148d6@nixpkgs.nixlore.dev>
In-Reply-To: <101039@nixpkgs.nixlore.dev>
References: <101039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101039/commits/6a5f9b3148d6758b050ebcafcb8215077e30bea1
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with recent versions of glibc.

ZHF: #97479(cherry picked from commit c15bcdd91f1272968ec6903fe49905ade8dd93ee)
---
 pkgs/servers/sql/percona/5.6.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/percona/5.6.x.nix b/pkgs/servers/sql/percona/5.6.x.nix
index 43c1de7ea849..46913525336f 100644
--- a/pkgs/servers/sql/percona/5.6.x.nix
+++ b/pkgs/servers/sql/percona/5.6.x.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "percona-server";
-  version = "5.6.43-84.3";
+  version = "5.6.49-89.0";
 
   src = fetchurl {
     url = "https://www.percona.com/downloads/Percona-Server-5.6/Percona-Server-${version}/source/tarball/percona-server-${version}.tar.gz";
-    sha256 = "1cc0lfmpq4pw90bcsszsygw06vd4j4bh3ph5x0yn3z7wddvmjlpw";
+    sha256 = "09qqk02iny7jvngyk6k2j0kk2sspc6gw8sm3i6nn97njbkihi697";
   };
 
   buildInputs = [ cmake bison ncurses openssl zlib libaio perl ];

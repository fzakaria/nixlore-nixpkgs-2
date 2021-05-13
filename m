From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gremlin-console: 3.4.10 -> 3.4.11
Date: Thu, 13 May 2021 13:34:43 +0000
Message-ID: <122831.patch.a6dcf427fed8@nixpkgs.nixlore.dev>
In-Reply-To: <122831@nixpkgs.nixlore.dev>
References: <122831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122831/commits/a6dcf427fed83ace24e1d3f529d9fa7923d9d18b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gremlin-console/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
index e6350dfb7cbc..b8fb85c8a133 100644
--- a/pkgs/applications/misc/gremlin-console/default.nix
+++ b/pkgs/applications/misc/gremlin-console/default.nix
@@ -2,10 +2,10 @@
 
 stdenv.mkDerivation rec {
   pname = "gremlin-console";
-  version = "3.4.10";
+  version = "3.4.11";
   src = fetchzip {
     url = "http://www-eu.apache.org/dist/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";
-    sha256 = "sha256-4/EcVjIc+8OMkll8OxE5oXiqk+w9k1Nv9ld8N7oFFp0=";
+    sha256 = "sha256-I9ZPAmYrSxkOpb9soq3hycx0HEBkyPcVWmBeTTr3zn0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

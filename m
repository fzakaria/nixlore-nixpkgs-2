From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cacert: add myself as maintainer
Date: Tue, 01 Dec 2020 19:30:05 +0000
Message-ID: <105610.patch.2eaa4bbd9726@nixpkgs.nixlore.dev>
In-Reply-To: <105610@nixpkgs.nixlore.dev>
References: <105610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105610/commits/2eaa4bbd9726cc38bbd722e6910ae230476b53c8
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17b1bde9c5b900e72b01db66a6ad8d0699bb10f4)
---
 pkgs/data/misc/cacert/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
index 8e62fd12ce21..f9e2cda992e0 100644
--- a/pkgs/data/misc/cacert/default.nix
+++ b/pkgs/data/misc/cacert/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation {
     homepage = "https://curl.haxx.se/docs/caextract.html";
     description = "A bundle of X.509 certificates of public Certificate Authorities (CA)";
     platforms = platforms.all;
-    maintainers = with maintainers; [ fpletz ];
+    maintainers = with maintainers; [ andir fpletz ];
     license = licenses.mpl20;
   };
 }

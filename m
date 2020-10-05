From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.ipfsapi: 0.4.2.post1 -> 0.6.1
Date: Mon, 05 Oct 2020 17:23:43 +0000
Message-ID: <99636.patch.b90ab189b8b0@nixpkgs.nixlore.dev>
In-Reply-To: <99636@nixpkgs.nixlore.dev>
References: <99636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99636/commits/b90ab189b8b09bcf7c517df1939103f3bd6a75c5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipfsapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ipfsapi/default.nix b/pkgs/development/python-modules/ipfsapi/default.nix
index 1778e5a81af6..5d0ff0662353 100644
--- a/pkgs/development/python-modules/ipfsapi/default.nix
+++ b/pkgs/development/python-modules/ipfsapi/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage {
   pname = "ipfsapi";
-  version = "0.4.2.post1";
+  version = "0.6.1";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "ipfs";
     repo = "py-ipfs-api";
-    rev = "0c485544a114f580c65e2ffbb5782efbf7fd9f61";
-    sha256 = "1v7f77cv95yv0v80gisdh71mj7jcq41xcfip6bqm57zfdbsa0xpn";
+    rev = version;
+    sha256 = "0asxl1wjp1g91an3s44rvma1xq2yxcdn94ridpjaazl6mghli9y2";
   };
 
   propagatedBuildInputs = [ six requests ];

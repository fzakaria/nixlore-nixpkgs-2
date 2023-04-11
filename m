From: "Daniel K Lyons" <dlyons@nrao.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distributed: unmark broken on aarch64
Date: Tue, 11 Apr 2023 21:49:30 +0000
Message-ID: <225813.patch.5d51efc13985@nixpkgs.nixlore.dev>
In-Reply-To: <225813@nixpkgs.nixlore.dev>
References: <225813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225813/commits/5d51efc13985608c48723c2270630b7c852ba1ae
X-GitHub-Login: dklyons81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distributed/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index 17aec987d953..78d6d87832f6 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -65,7 +65,6 @@ buildPythonPackage rec {
     description = "Distributed computation in Python";
     homepage = "https://distributed.readthedocs.io/";
     license = licenses.bsd3;
-    platforms = platforms.x86; # fails on aarch64
     maintainers = with maintainers; [ teh costrouc ];
   };
 }

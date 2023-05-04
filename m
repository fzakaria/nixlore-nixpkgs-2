From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.ledgerblue: 0.1.41 -> 0.1.47
Date: Thu, 04 May 2023 11:25:50 +0000
Message-ID: <229882.patch.1d3ffa6fbca2@nixpkgs.nixlore.dev>
In-Reply-To: <229882@nixpkgs.nixlore.dev>
References: <229882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229882/commits/1d3ffa6fbca2ccbd67c3a26668c95b301ab5b7d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledgerblue/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
index be5b87146901..d6b316b3db1f 100644
--- a/pkgs/development/python-modules/ledgerblue/default.nix
+++ b/pkgs/development/python-modules/ledgerblue/default.nix
@@ -8,8 +8,9 @@
 , protobuf
 , pycrypto
 , pycryptodomex
-, pythonOlder
+, pyelftools
 , python-u2flib-host
+, pythonOlder
 , websocket-client
 }:
 
@@ -33,6 +34,7 @@ buildPythonPackage rec {
     protobuf
     pycrypto
     pycryptodomex
+    pyelftools
     python-u2flib-host
     websocket-client
   ];

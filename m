From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pelican: fix hash
Date: Thu, 19 Aug 2021 11:04:29 +0000
Message-ID: <134787.patch.ef3a076c4e50@nixpkgs.nixlore.dev>
In-Reply-To: <134787@nixpkgs.nixlore.dev>
References: <134787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134787/commits/ef3a076c4e5042487e6f47f96c16c8d853bdc6a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pelican/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 3810f2d89976..3f9d2e0ceb0a 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "getpelican";
     repo = pname;
     rev = version;
-    sha256 = "10a0dl8aw1vhyz8nangcd3cqwpa2axmqrr04c1k390qlnd3lr8yc";
+    sha256 = "0xrz0cmjyaylr81rmy5i3qbp4ms1iwh0gpb07q1dwljffb8xzbhr";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     extraPostFetch = ''

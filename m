From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/thelounge: add name to test
Date: Wed, 26 Jan 2022 01:49:50 +0000
Message-ID: <156796.patch.b69bb49d18c6@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796/commits/b69bb49d18c6c0ec284f5ede38db14b8b77752bf
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/thelounge.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/thelounge.nix b/nixos/tests/thelounge.nix
index f1b2584fa9bf..26d15cde7a40 100644
--- a/nixos/tests/thelounge.nix
+++ b/nixos/tests/thelounge.nix
@@ -1,4 +1,6 @@
 import ./make-test-python.nix {
+  name = "thelounge";
+
   nodes =
     let
       mkTestRunner =

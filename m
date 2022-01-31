From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/thelounge: add name to test
Date: Mon, 31 Jan 2022 04:20:19 +0000
Message-ID: <157477.patch.a82ba8a4028f@nixpkgs.nixlore.dev>
In-Reply-To: <157477@nixpkgs.nixlore.dev>
References: <157477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157477/commits/a82ba8a4028f738ecf8b3b5b206a46d516a95b4a
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/thelounge/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/thelounge/default.nix b/nixos/tests/thelounge/default.nix
index 4580daf85ef3..d709c40ba39d 100644
--- a/nixos/tests/thelounge/default.nix
+++ b/nixos/tests/thelounge/default.nix
@@ -1,4 +1,6 @@
 import ../make-test-python.nix {
+  name = "thelounge";
+
   nodes =
     let
       mkUnwrappedTestRunner =

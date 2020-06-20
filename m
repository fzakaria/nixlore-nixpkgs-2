From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] Add a bit of documentation
Date: Sat, 20 Jun 2020 11:11:25 +0000
Message-ID: <91160.patch.b42212f6f0c6@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b42212f6f0c617e7bbe0435fbb9e072545508521
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/x1/6th-gen/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lenovo/thinkpad/x1/6th-gen/default.nix b/lenovo/thinkpad/x1/6th-gen/default.nix
index c0b4fbd785e1..7044d2879cf4 100644
--- a/lenovo/thinkpad/x1/6th-gen/default.nix
+++ b/lenovo/thinkpad/x1/6th-gen/default.nix
@@ -1,3 +1,8 @@
+# A good source of information about how to fix the issues still
+# standing with kernel 4.6.11 is the following wiki page:
+# https://wiki.archlinux.org/index.php/Lenovo_ThinkPad_X1_Carbon_(Gen_6). The
+# TrackPoint and TouchPad issues there seem to have been fixed already.
+
 { config, pkgs, ... }:
 {
   imports = [

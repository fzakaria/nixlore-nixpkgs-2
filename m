From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] Add basic t480s profile
Date: Sat, 20 Jun 2020 11:11:29 +0000
Message-ID: <91160.patch.c354d591a77b@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/c354d591a77b7566795f19780c7308bf34b14788
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/t480s/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 lenovo/thinkpad/t480s/default.nix

diff --git a/lenovo/thinkpad/t480s/default.nix b/lenovo/thinkpad/t480s/default.nix
new file mode 100644
index 000000000000..026332e4e9cd
--- /dev/null
+++ b/lenovo/thinkpad/t480s/default.nix
@@ -0,0 +1,9 @@
+{ config, lib, pkgs, ... }:
+
+{
+  imports = [
+    ../../../common/cpu/intel
+    ../acpi_call.nix
+    ../.
+  ];
+}

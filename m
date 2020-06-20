From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] Add ThinkPad X270 profile
Date: Sat, 20 Jun 2020 11:11:33 +0000
Message-ID: <91160.patch.585a13d8b929@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/585a13d8b929aba086bed5f1fa3317afd30c39b3
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.org                       | 1 +
 lenovo/thinkpad/x270/default.nix | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 lenovo/thinkpad/x270/default.nix

diff --git a/README.org b/README.org
index 20c5670af8c8..435241c63af6 100644
--- a/README.org
+++ b/README.org
@@ -34,6 +34,7 @@ should look like:
 | Lenovo ThinkPad X220      | ~<nixos-hardware/lenovo/thinkpad/x220>~    |
 | Lenovo ThinkPad X230      | ~<nixos-hardware/lenovo/thinkpad/x230>~    |
 | Lenovo ThinkPad X250      | ~<nixos-hardware/lenovo/thinkpad/x250>~    |
+| Lenovo ThinkPad X270      | ~<nixos-hardware/lenovo/thinkpad/x270>~    |
 | [[file:microsoft/surface-pro/3][Microsoft Surface Pro 3]]   | ~<nixos-hardware/microsoft/surface-pro/3>~ |
 | PC Engines APU            | ~<nixos-hardware/pcengines/apu>~           |
 | [[file:raspberry-pi/2][Raspberry Pi 2]]            | ~<nixos-hardware/raspberry-pi/2>~          |
diff --git a/lenovo/thinkpad/x270/default.nix b/lenovo/thinkpad/x270/default.nix
new file mode 100644
index 000000000000..870d9a857742
--- /dev/null
+++ b/lenovo/thinkpad/x270/default.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../.
+    ../../../common/cpu/intel
+  ];
+}

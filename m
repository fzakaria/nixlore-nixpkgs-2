From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] apple/macbook-air/4: add
Date: Sat, 20 Jun 2020 11:10:41 +0000
Message-ID: <91160.patch.88bd1266a78d@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/88bd1266a78d88bea8efaec6ed6e2ba714f0872b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/macbook-air/4/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 apple/macbook-air/4/default.nix

diff --git a/apple/macbook-air/4/default.nix b/apple/macbook-air/4/default.nix
new file mode 100644
index 000000000000..c6ed7e67ad66
--- /dev/null
+++ b/apple/macbook-air/4/default.nix
@@ -0,0 +1,7 @@
+{
+  imports = [ ../. ];
+
+  boot.kernelParams = [
+    "acpi_backlight=vendor"
+  ];
+}

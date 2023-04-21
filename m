From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib/systems/examples.nix: add tillitis (soft core on fpga)
Date: Fri, 21 Apr 2023 07:29:58 +0000
Message-ID: <227404.patch.d0eeeb9d8ea6@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/d0eeeb9d8ea64c0f999b29765ee66e89c2ff58dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9ea2e3b56e92..a1483dcbdf43 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -135,6 +135,11 @@ rec {
     libc = "newlib";
   };
 
+  tillitis = {
+    config = "riscv32-none-elf";
+    isStatic = true;
+  };
+
   mmix = {
     config = "mmix-unknown-mmixware";
     libc = "newlib";

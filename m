From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] minimal-bootstrap.mes-libc: This can be all source
Date: Sun, 14 May 2023 18:09:35 +0000
Message-ID: <231894.patch.5a78c28a10a9@nixpkgs.nixlore.dev>
In-Reply-To: <231894@nixpkgs.nixlore.dev>
References: <231894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231894/commits/5a78c28a10a9d39485511a8f33a163c8d156a9d5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
index 28aa2a978f64..94ad272a2762 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
@@ -39,7 +39,6 @@ kaem.runCommand "${pname}-${version}" {
 
   # mescc compiled libc.a
   mkdir -p ''${out}/lib/x86-mes
-  cp ${mes}/lib/x86-mes/libc.a ''${out}/lib/x86-mes
 
   # libc.c
   catm ''${TMPDIR}/first.c ${lib.concatStringsSep " " firstLibc}

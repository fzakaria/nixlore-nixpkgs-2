From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix linter warning
Date: Sat, 10 Jul 2021 09:11:37 +0000
Message-ID: <129829.patch.8f5314cccc3d@nixpkgs.nixlore.dev>
In-Reply-To: <129829@nixpkgs.nixlore.dev>
References: <129829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129829/commits/8f5314cccc3d09ad949a434eca3102d9c4758a29
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 021acc825a8e..67d02314a662 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -611,7 +611,7 @@ class Machine:
 
             tic = time.time()
             if self.shell.recv(1024) == 0:
-                 raise Exception("connect failed (qemu died)")
+                raise Exception("connect failed (qemu died)")
             # TODO: Timeout
             toc = time.time()
 

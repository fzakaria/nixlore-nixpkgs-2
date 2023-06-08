From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/boot: Remove unreferenced variable
Date: Thu, 08 Jun 2023 23:09:38 +0000
Message-ID: <236758.patch.ff5d7bbb219c@nixpkgs.nixlore.dev>
In-Reply-To: <236758@nixpkgs.nixlore.dev>
References: <236758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236758/commits/ff5d7bbb219c756dbf1218c87f2ed1873a6bad10
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended by ShellCheck
<https://www.shellcheck.net/wiki/SC2034>.
---
 nixos/modules/system/boot/stage-1-init.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 61b1d4af3d5d..cdebffc3beef 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -10,7 +10,6 @@ info() {
     fi
 }
 
-extraUtils="@extraUtils@"
 export LD_LIBRARY_PATH=@extraUtils@/lib
 export PATH=@extraUtils@/bin
 ln -s @extraUtils@/bin /bin

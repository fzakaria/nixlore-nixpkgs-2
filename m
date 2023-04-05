From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] xmrig-cuda: set platform from unix to linux
Date: Wed, 05 Apr 2023 18:07:03 +0000
Message-ID: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/6b7ccec01cd01aaa1672a29b588371ae1176f7b4
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
index f53c62710824..17c3120293dc 100644
--- a/pkgs/applications/misc/xmrig/xmrig-cuda.nix
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -56,7 +56,7 @@ backendStdenv.mkDerivation rec {
     description = "CUDA library for XMRig";
     homepage = "https://github.com/xmrig/xmrig-cuda";
     license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ mrfoxpro ];
   };
 }

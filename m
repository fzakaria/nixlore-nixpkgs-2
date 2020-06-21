From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] linux/hardened-patches/5.6.5: init at 5.6.5.a
Date: Sun, 21 Jun 2020 12:16:52 +0000
Message-ID: <91225.patch.b8f07b6b7265@nixpkgs.nixlore.dev>
In-Reply-To: <91225@nixpkgs.nixlore.dev>
References: <91225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91225/commits/b8f07b6b726559a513fa9aa65f23703612d9efce
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fd9293703654eb271ad7baf7c4fa7b7043af8dd)
---
 pkgs/os-specific/linux/kernel/hardened-patches.json | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened-patches.json b/pkgs/os-specific/linux/kernel/hardened-patches.json
index a0042ad7953a..45d95ba3ec41 100644
--- a/pkgs/os-specific/linux/kernel/hardened-patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened-patches.json
@@ -13,5 +13,10 @@
         "sha256": "154iz7i9l0hihjrmfk6rjh7hhqwyhsdjr2c74m3dhadrlm5hwy89",
         "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.32.a/linux-hardened-5.4.32.a.patch",
         "version_suffix": "NixOS-a"
+    },
+    "5.6.5": {
+        "sha256": "19cdpygm5zx3szxl456lfjg5sffqcmn18470wv7prm8rf6liqdj3",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.6.5.a/linux-hardened-5.6.5.a.patch",
+        "version_suffix": "a"
     }
 }

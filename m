From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] apple/macbook-pro/11-5: Change README to markdown
Date: Sat, 20 Jun 2020 11:11:47 +0000
Message-ID: <91160.patch.e31b17512822@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/e31b17512822fb7be589ee3701621413a36b1c64
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.wiki is just plain distracting to edit, markdown allows me to quickly write
up accompanying docs.
---
 apple/macbook-pro/11-5/README.md   | 12 ++++++++++++
 apple/macbook-pro/11-5/README.wiki | 12 ------------
 2 files changed, 12 insertions(+), 12 deletions(-)
 create mode 100644 apple/macbook-pro/11-5/README.md
 delete mode 100644 apple/macbook-pro/11-5/README.wiki

diff --git a/apple/macbook-pro/11-5/README.md b/apple/macbook-pro/11-5/README.md
new file mode 100644
index 000000000000..49ddc4ad8ad5
--- /dev/null
+++ b/apple/macbook-pro/11-5/README.md
@@ -0,0 +1,12 @@
+# Apple MacBook Pro 11,5
+
+This configuration will **not** work with MacBook Pro 11,2 or 11,3 models.
+
+The [MacBookPro11,4 and MacBookPro11,5](https://support.apple.com/kb/SP719) models ship with a discrete ATI graphics card (whereas MacBookPro11,2 and MacBookPro11,3 ship with NVidia cards). This is alongside the usual integrated Intel GPU.
+
+You may wish to look into dynamic switching between integrated and discrete graphics, but this config doesn't attempt it.
+
+## Additional resources
+
+* Arch linux wiki: [MacBookPro11,x](https://wiki.archlinux.org/index.php/MacBookPro11,x)
+* Kernel patches: [MacBookPro11,x](https://bugzilla.kernel.org/buglist.cgi?quicksearch=macbookpro11)
diff --git a/apple/macbook-pro/11-5/README.wiki b/apple/macbook-pro/11-5/README.wiki
deleted file mode 100644
index a5070ea860bf..000000000000
--- a/apple/macbook-pro/11-5/README.wiki
+++ /dev/null
@@ -1,12 +0,0 @@
-= Apple MacBook Pro 11,5 =
-
-This configuration will '''not''' work with MacBook Pro 11,2 or 11,3 models.
-
-The [https://support.apple.com/kb/SP719 MacBookPro11,4 and MacBookPro11,5] models ship with a discrete ATI graphics card (whereas MacBookPro11,2 and MacBookPro11,3 ship with NVidia cards). This is alongside the usual integrated Intel GPU.
-
-You may wish to look into dynamic switching between integrated and discrete graphics, but this config doesn't attempt it.
-
-== Additional resources ==
-
-* Arch linux wiki: [https://wiki.archlinux.org/index.php/MacBookPro11,x MacBookPro11,x]
-* Kernel patches: [https://bugzilla.kernel.org/buglist.cgi?quicksearch=macbookpro11 MacBookPro11,x]

From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers: Add myself (nicoo) to the list
Date: Mon, 08 Feb 2021 17:10:54 +0000
Message-ID: <112413.patch.bcbe48355fff@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/bcbe48355fff89db5eab7a34c3ea4fc62cf3149a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d227e348b101..00889dde7cdd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6649,6 +6649,21 @@
     githubId = 8214542;
     name = "Nicolò Balzarotti";
   };
+  nicoo = {
+    name = "nicoo";
+    email = "nicoo@debian.org";
+
+    github = "nicoo";
+    githubId = 1155801;
+    keys = [{
+      longkeyid = "rsa4096/0xEC9D370872BC7A8C";
+      fingerprint = "E44E 9EA5 4B8E 256A FB73  49D3 EC9D 3708 72BC 7A8C";
+    }, {
+      # TODO: Update after rollover
+      longkeyid = "ed25519/0x0F63562823B906C5";
+      fingerprint = "87F0 9D62 2010 10F0 6112  78E5 0F63 5628 23B9 06C5";
+    }];
+  };
   NieDzejkob = {
     email = "kuba@kadziolka.net";
     github = "NieDzejkob";

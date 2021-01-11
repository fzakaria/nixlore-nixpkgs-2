From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nextcloud: add documentation for phpExtraExtensions option
Date: Mon, 11 Jan 2021 17:15:49 +0000
Message-ID: <109035.patch.6cf2b5466dd9@nixpkgs.nixlore.dev>
In-Reply-To: <109035@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035/commits/6cf2b5466dd9f06b5b3982ee07d4065e1256de93
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.xml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
index f71c8df6c6d4..6cbfda118c4f 100644
--- a/nixos/modules/services/web-apps/nextcloud.xml
+++ b/nixos/modules/services/web-apps/nextcloud.xml
@@ -182,6 +182,17 @@
   </para>
  </section>
 
+ <section xml:id="installing-apps-php-extensions-nextcloud">
+  <title>Installing Apps and PHP extensions</title>
+
+  <para>
+   Nextcloud apps are installed statefully through the web interface.
+
+   Some apps may require extra PHP extensions to be installed.
+   This can be configured with the <xref linkend="opt-services.nextcloud.phpExtraExtensions" /> setting.
+  </para>
+ </section>
+
  <section xml:id="module-services-nextcloud-maintainer-info">
   <title>Maintainer information</title>
 

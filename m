From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] nixos/manual: replace <quote> with quotes
Date: Wed, 04 Jan 2023 08:06:44 +0000
Message-ID: <208983.patch.d6fb4b0738d2@nixpkgs.nixlore.dev>
In-Reply-To: <208983@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983/commits/d6fb4b0738d24558b9ee81239cda39d753591a5d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pandoc will turn them back into <quote> elements once we turn smart
quotes on (which we will not do at the start to keep diffs small).
---
 nixos/modules/services/misc/taskserver/doc.xml | 2 +-
 nixos/modules/services/web-apps/discourse.xml  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/doc.xml b/nixos/modules/services/misc/taskserver/doc.xml
index e3f778f3159b..84046748a53d 100644
--- a/nixos/modules/services/misc/taskserver/doc.xml
+++ b/nixos/modules/services/misc/taskserver/doc.xml
@@ -19,7 +19,7 @@
    Taskserver does all of its authentication via TLS using client certificates,
    so you either need to roll your own CA or purchase a certificate from a
    known CA, which allows creation of client certificates. These certificates
-   are usually advertised as <quote>server certificates</quote>.
+   are usually advertised as "server certificates".
   </para>
 
   <para>
diff --git a/nixos/modules/services/web-apps/discourse.xml b/nixos/modules/services/web-apps/discourse.xml
index d9c0d369699f..0fe550b89c1e 100644
--- a/nixos/modules/services/web-apps/discourse.xml
+++ b/nixos/modules/services/web-apps/discourse.xml
@@ -167,7 +167,7 @@ services.discourse = {
    <section xml:id="module-services-discourse-site-settings">
      <title>Site settings</title>
      <para>
-       <quote>Site settings</quote> are the settings that can be
+       "Site settings" are the settings that can be
        changed through the <productname>Discourse</productname>
        UI. Their <emphasis>default</emphasis> values can be set using
        <xref linkend="opt-services.discourse.siteSettings" />.

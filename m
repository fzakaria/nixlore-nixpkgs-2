From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] citrix_workspace: update docs about selfservice
Date: Wed, 17 Jun 2020 21:40:25 +0000
Message-ID: <90692.patch.af83f9a24e65@nixpkgs.nixlore.dev>
In-Reply-To: <90692@nixpkgs.nixlore.dev>
References: <90692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90692/commits/af83f9a24e65d92f97270b733dc8bf8d235a6f2d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/citrix.xml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/doc/builders/packages/citrix.xml b/doc/builders/packages/citrix.xml
index 44d8290b9107..16f1bc6f8f21 100644
--- a/doc/builders/packages/citrix.xml
+++ b/doc/builders/packages/citrix.xml
@@ -15,6 +15,20 @@
   </para>
  </section>
 
+ <section xml:id="sec-citrix-selfservice">
+  <title>Citrix Selfservice</title>
+  <para>
+   The <link xlink:href="https://support.citrix.com/article/CTX200337">selfservice</link> is an application managing Citrix desktops and applications. Please note that this feature only works with at least <package>citrix_workspace_20_06_0</package> and later versions.
+  </para>
+  <para>
+   In order to set this up, you first have to <link xlink:href="https://its.uiowa.edu/support/article/102186">download the <literal>.cr</literal> file from the Netscaler Gateway</link>. After that you can configure the <command>selfservice</command> like this:
+   <screen>
+    <prompt>$ </prompt>storebrowse -C ~/Downloads/receiverconfig.cr
+    <prompt>$ </prompt>selfservice
+   </screen>
+  </para>
+ </section>
+
  <section xml:id="sec-citrix-custom-certs">
   <title>Custom certificates</title>
 

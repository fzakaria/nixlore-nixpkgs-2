From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] regen release notes
Date: Wed, 08 Feb 2023 22:53:10 +0000
Message-ID: <215397.patch.db4a9a5d876e@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397/commits/db4a9a5d876e60be7a09327a53a0e00ba5e902fd
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index b4041c026129..518b403b4847 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -525,6 +525,26 @@
           follows:
         </para>
         <itemizedlist spacing="compact">
+          <listitem>
+            <para>
+              <literal>services.openssh.authorizedKeysFile</literal> to
+              <literal>services.openssh.settings.AuthorizedKeysFile</literal>
+            </para>
+          </listitem>
+          <listitem>
+            <para>
+              <literal>services.openssh.authorizedKeysCommand</literal>
+              to
+              <literal>services.openssh.settings.AuthorizedKeysCommand</literal>
+            </para>
+          </listitem>
+          <listitem>
+            <para>
+              <literal>services.openssh.authorizedKeysCommandUser</literal>
+              to
+              <literal>services.openssh.settings.AuthorizedKeysCommandUser</literal>
+            </para>
+          </listitem>
           <listitem>
             <para>
               <literal>services.openssh.forwardX11</literal> to

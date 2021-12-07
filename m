From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] Add from_md docs
Date: Tue, 07 Dec 2021 04:25:11 +0000
Message-ID: <149241.patch.b88330797421@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/b88330797421cd7c14d920a49f4b2a486fb884d9
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/configuration/luks-file-systems.section.xml  | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/from_md/configuration/luks-file-systems.section.xml b/nixos/doc/manual/from_md/configuration/luks-file-systems.section.xml
index 42b766eba98b..f937f6f8618a 100644
--- a/nixos/doc/manual/from_md/configuration/luks-file-systems.section.xml
+++ b/nixos/doc/manual/from_md/configuration/luks-file-systems.section.xml
@@ -79,6 +79,15 @@ boot.initrd.luks.devices.&quot;/dev/sda2&quot;.fido2.credential = &quot;f1d00200
     </para>
     <programlisting language="bash">
 boot.initrd.luks.devices.&quot;/dev/sda2&quot;.fido2.passwordLess = true;
+</programlisting>
+    <para>
+      With a passwordless setup described above, you can enable
+      <literal>askForPin</literal> if your device requires asking for a
+      PIN, such as
+      <link xlink:href="https://www.yubico.com/">Yubikey</link>.
+    </para>
+    <programlisting language="bash">
+boot.initrd.luks.devices.&quot;/dev/sda2&quot;.fido2.askForPin = true;
 </programlisting>
   </section>
 </section>

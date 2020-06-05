From: "_" <a@b.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual: Update commit message format
Date: Fri, 05 Jun 2020 12:22:37 +0000
Message-ID: <89536.patch.ec3c0eecdc50@nixpkgs.nixlore.dev>
In-Reply-To: <89536@nixpkgs.nixlore.dev>
References: <89536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89536/commits/ec3c0eecdc50746555d51961dac3ce5a44318762
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/contributing/submitting-changes.xml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
index a88965f5cc60..1a2a6c61b8ca 100644
--- a/doc/contributing/submitting-changes.xml
+++ b/doc/contributing/submitting-changes.xml
@@ -59,7 +59,7 @@
      Format the commit in a following way:
     </para>
 <programlisting>
-(pkg-name | nixos/&lt;module>): (from -> to | init at version | refactor | etc)
+	(pkg-name | nixos/&lt;module>): (from -> to | from ->! breaking_update_to | init at version | refactor | etc)
 Additional information.
 </programlisting>
     <itemizedlist>
@@ -77,6 +77,11 @@ Additional information.
           <command>firefox: 54.0.1 -> 55.0</command>
          </para>
         </listitem>
+        <listitem>
+         <para>
+          <command>onedrive: 2.3.13 ->! 2.4.2 (Notice the exclamation mark to be used when an update requires user intervention</command>
+         </para>
+        </listitem>
         <listitem>
          <para>
           <command>nixos/hydra: add bazBaz option</command>

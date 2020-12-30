From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/gnome3: Note the reintroduction of epiphany in release notes
Date: Wed, 30 Dec 2020 18:06:06 +0000
Message-ID: <107981.patch.ebd810cc1d96@nixpkgs.nixlore.dev>
In-Reply-To: <107981@nixpkgs.nixlore.dev>
References: <107981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107981/commits/ebd810cc1d96598233a95c62c3996acc6cbe33a2
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ed99878944d3c0901ddb2733d156f1d4e987d96)
---
 nixos/doc/manual/release-notes/rl-2009.xml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 81a141dd5562..20b818c69262 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -1343,6 +1343,14 @@ CREATE ROLE postgres LOGIN SUPERUSER;
       It was chosen to do this as it has a usability breaking issue (see issue <link xlink:href="https://github.com/NixOS/nixpkgs/issues/98819">#98819</link>)
       that makes it unsuitable to be a default app.
     </para>
+    <note>
+      <para>
+        Issue <link
+        xlink:href="https://github.com/NixOS/nixpkgs/issues/98819">#98819</link>
+        is now fixed and <package>gnome3.epiphany</package> is once
+        again installed by default.
+      </para>
+    </note>
    </listitem>
    <listitem>
      <para>

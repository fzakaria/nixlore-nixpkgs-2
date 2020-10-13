From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add nvidia prime changes
Date: Tue, 13 Oct 2020 06:01:36 +0000
Message-ID: <100381.patch.aefbe11eddff@nixpkgs.nixlore.dev>
In-Reply-To: <100381@nixpkgs.nixlore.dev>
References: <100381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100381/commits/aefbe11eddff7f810f813484e121591e6f67ca5a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82e2fdea1e63e510606097721b73df82cfab9b10)
---
 nixos/doc/manual/release-notes/rl-2009.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index f4fa9fcea45a..854f77b30625 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -1149,6 +1149,13 @@ CREATE ROLE postgres LOGIN SUPERUSER;
      functionally redundent.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The <literal>hardware.nvidia.optimus_prime.enable</literal> service has been renamed to
+     <literal>hardware.nvidia.prime.sync.enable</literal> and has many new enhancements.
+     Related nvidia prime settings may have also changed.
+    </para>
+   </listitem>
    <listitem>
     <para>
      The package <package>nextcloud17</package> has been removed and <package>nextcloud18</package> was marked as insecure

From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: rl-2105: mention new nix.gc.automatic default
Date: Mon, 26 Apr 2021 16:39:33 +0000
Message-ID: <120759.patch.3ddd26fdf60d@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759/commits/3ddd26fdf60de66fb0073b3f9946d66478e80f8c
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2105.xml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
index 5fbef88c4a5c..99224b446dc5 100644
--- a/nixos/doc/manual/release-notes/rl-2105.xml
+++ b/nixos/doc/manual/release-notes/rl-2105.xml
@@ -706,6 +706,11 @@ environment.systemPackages = [
      for details.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The setting <xref linkend="opt-nix.gc.automatic" /> defaults to <literal>true</literal> now.
+    </para>
+   </listitem>
    <listitem>
     <para>
      The Mailman NixOS module (<literal>services.mailman</literal>) has a new

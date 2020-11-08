From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] doc: 20.09 release notes: remove duplicate service list entry
Date: Sun, 08 Nov 2020 16:26:03 +0000
Message-ID: <103150.patch.3295c978743a@nixpkgs.nixlore.dev>
In-Reply-To: <103150@nixpkgs.nixlore.dev>
References: <103150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103150/commits/3295c978743a511530fddbb79122411230db7a62
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opt-services.foldingathome.enable was listed twice

(cherry picked from commit b620257bb778cdaaec82869916dae3264d761ba5)
---
 nixos/doc/manual/release-notes/rl-2009.xml | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 3dfc6cd47ae3..517e7226a147 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -401,11 +401,6 @@
        <xref linkend="opt-services.foldingathome.enable" /> Folding@home client.
       </para>
      </listitem>
-     <listitem>
-      <para>
-       <xref linkend="opt-services.foldingathome.enable" /> Folding@home client.
-      </para>
-     </listitem>
      <listitem>
       <para>
        <xref linkend="opt-services.gerrit.enable" /> Web-based team code collaboration tool.

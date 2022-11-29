From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-notes: add entry for #191713
Date: Tue, 29 Nov 2022 23:42:13 +0000
Message-ID: <203686.patch.ac99db9a61d0@nixpkgs.nixlore.dev>
In-Reply-To: <203686@nixpkgs.nixlore.dev>
References: <203686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203686/commits/ac99db9a61d0f93d1c013358b3a4e189e9d163e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4f053f0e4f5cfe53d8d3a4d9c7f5bf2630812c9)
---
 .../doc/manual/from_md/release-notes/rl-2211.section.xml | 9 +++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md        | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 3061c27585fc..4e4b0923db6c 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -814,6 +814,15 @@
           <literal>nix.checkConfig</literal> previously did.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>nix.buildMachines</literal> got a new submodule
+          option <literal>protocol</literal>. An undocumented hack to
+          set the protocol via <literal>hostName</literal> is no longer
+          working and the <literal>protocol</literal> option should be
+          used instead.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>generateOptparseApplicativeCompletions</literal> and
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index f8442be4351d..fccb00ff0156 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -266,6 +266,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - The `nix.checkConfig` option now fully disables the config check. The new `nix.checkAllErrors` option behaves like `nix.checkConfig`  previously did.
 
+- `nix.buildMachines` got a new submodule option `protocol`. An undocumented hack to set the protocol via `hostName` is no longer working and the `protocol` option should be used instead.
+
 - `generateOptparseApplicativeCompletions` and `generateOptparseApplicativeCompletion` from `haskell.lib.compose`
   (and `haskell.lib`) have been deprecated in favor of `generateOptparseApplicativeCompletions` (plural!) as
   provided by the haskell package sets (so `haskellPackages.generateOptparseApplicativeCompletions` etc.).

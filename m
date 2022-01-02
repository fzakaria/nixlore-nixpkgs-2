From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mattermost: update release notes for Mattermost 5.x/6 split
Date: Sun, 02 Jan 2022 00:45:00 +0000
Message-ID: <153141.patch.e121b6fadb98@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141/commits/e121b6fadb98981b2401404d16ffc2fa8a515e7e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2205.section.xml  | 8 ++++++--
 nixos/doc/manual/release-notes/rl-2205.section.md         | 6 ++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index a57fd5186cbc..3df95b8e5f86 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -32,8 +32,12 @@
       </listitem>
       <listitem>
         <para>
-          Mattermost has been updated to version 6.2. Migrations may
-          take a while, see the
+          Mattermost 6 is now available, and can be selected with
+          <literal>services.mattermost.package</literal> using the
+          <literal>mattermost_6</literal> attribute. The default is
+          still Mattermost 5, as this is Mattermost’s extended support
+          release. If you upgrade from a previous Mattermost version to
+          6, migrations may take a while. See the
           <link xlink:href="https://docs.mattermost.com/install/self-managed-changelog.html#release-v6.2-feature-release">upgrade
           notes</link>.
         </para>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 804db667ecfb..1c1496b54a49 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -13,8 +13,10 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - PHP 8.1 is now available
 
-- Mattermost has been updated to version 6.2. Migrations may take a while,
-  see the [upgrade notes](https://docs.mattermost.com/install/self-managed-changelog.html#release-v6.2-feature-release).
+- Mattermost 6 is now available, and can be selected with `services.mattermost.package`
+  using the `mattermost_6` attribute. The default is still Mattermost 5, as this is
+  Mattermost's extended support release. If you upgrade from a previous Mattermost
+  version to 6, migrations may take a while. See the [upgrade notes](https://docs.mattermost.com/install/self-managed-changelog.html#release-v6.2-feature-release).
 
 ## New Services {#sec-release-22.05-new-services}
 

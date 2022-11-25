From: "Leonardo Taglialegne" <cmt.miniBill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in 22.11 release notes
Date: Fri, 25 Nov 2022 14:50:23 +0000
Message-ID: <202866.patch.6d77ca3ffd69@nixpkgs.nixlore.dev>
In-Reply-To: <202866@nixpkgs.nixlore.dev>
References: <202866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202866/commits/6d77ca3ffd69ddf5b1b233033697836b64e23712
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2211.section.xml | 2 +-
 nixos/doc/manual/release-notes/rl-2211.section.md          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index e4ed65984e67..b0f3688d14dc 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -656,7 +656,7 @@
           <literal>22.11</literal>. This is to make sure that people
           using
           <link xlink:href="https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html">server-side
-          encryption</link> don’t loose access to their files.
+          encryption</link> don’t lose access to their files.
         </para>
         <para>
           In any other case it’s safe to use OpenSSL 3 for PHP’s openssl
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 14a1de27e951..72d16c4771a3 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -210,7 +210,7 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - The `openssl`-extension for the PHP interpreter used by Nextcloud is built against OpenSSL 1.1 if
   [](#opt-system.stateVersion) is below `22.11`. This is to make sure that people using [server-side encryption](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html)
-  don't loose access to their files.
+  don't lose access to their files.
 
   In any other case it's safe to use OpenSSL 3 for PHP's openssl extension. This can be done by setting
   [](#opt-services.nextcloud.enableBrokenCiphersForSSE) to `false`.

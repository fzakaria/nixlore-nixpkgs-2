From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos: use only URI fragment in manual options links
Date: Sat, 03 Jul 2021 16:13:05 +0000
Message-ID: <129154.patch.a3480a0e6959@nixpkgs.nixlore.dev>
In-Reply-To: <129154@nixpkgs.nixlore.dev>
References: <129154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129154/commits/a3480a0e6959f69bdbafe31c4cce2c731a929934
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/installation/changing-config.chapter.xml      | 8 ++++----
 nixos/doc/manual/installation/changing-config.chapter.md  | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/changing-config.chapter.xml b/nixos/doc/manual/from_md/installation/changing-config.chapter.xml
index c88fc6bbdafb..86f0b15b41c5 100644
--- a/nixos/doc/manual/from_md/installation/changing-config.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/changing-config.chapter.xml
@@ -17,10 +17,10 @@
   <warning>
     <para>
       This command doesn't start/stop
-      <link xlink:href="options.html#opt-systemd.user.services">user
-      services</link> automatically. <literal>nixos-rebuild</literal>
-      only runs a <literal>daemon-reload</literal> for each user with
-      running user services.
+      <link linkend="opt-systemd.user.services">user services</link>
+      automatically. <literal>nixos-rebuild</literal> only runs a
+      <literal>daemon-reload</literal> for each user with running user
+      services.
     </para>
   </warning>
   <warning>
diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
index 4ed6859ce246..8a404f085d7c 100644
--- a/nixos/doc/manual/installation/changing-config.chapter.md
+++ b/nixos/doc/manual/installation/changing-config.chapter.md
@@ -13,7 +13,7 @@ booting, and try to realise the configuration in the running system
 (e.g., by restarting system services).
 
 ::: {.warning}
-This command doesn\'t start/stop [user services](options.html#opt-systemd.user.services)
+This command doesn\'t start/stop [user services](#opt-systemd.user.services)
 automatically. `nixos-rebuild` only runs a `daemon-reload` for each user with running
 user services.
 :::

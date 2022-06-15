From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: mention nix-channel --update after changing a channel
Date: Wed, 15 Jun 2022 11:58:35 +0000
Message-ID: <177753.patch.81eb2f96101b@nixpkgs.nixlore.dev>
In-Reply-To: <177753@nixpkgs.nixlore.dev>
References: <177753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177753/commits/81eb2f96101b54d59eaa7f17a576491634b1cfb2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/installation/upgrading.chapter.xml | 4 ++++
 nixos/doc/manual/installation/upgrading.chapter.md          | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/nixos/doc/manual/from_md/installation/upgrading.chapter.xml b/nixos/doc/manual/from_md/installation/upgrading.chapter.xml
index 11fe1d317ccd..8cd233e8dac2 100644
--- a/nixos/doc/manual/from_md/installation/upgrading.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/upgrading.chapter.xml
@@ -94,6 +94,10 @@ nixos https://nixos.org/channels/nixos-unstable
   <programlisting>
 # nix-channel --add https://nixos.org/channels/nixos-unstable nixos
 </programlisting>
+  <para>
+    After you have changed a channel, run
+    <literal>nix-channel --update</literal> to download it.
+  </para>
   <para>
     You can then upgrade NixOS to the latest version in your chosen
     channel by running
diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index 2644979bc9db..02a5c27dc00b 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -72,6 +72,8 @@ And if you want to live on the bleeding edge:
 # nix-channel --add https://nixos.org/channels/nixos-unstable nixos
 ```
 
+After you have changed a channel, run `nix-channel --update` to download it.
+
 You can then upgrade NixOS to the latest version in your chosen channel
 by running
 

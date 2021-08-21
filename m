From: "Antoine Martin" <antoine@alarsyo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wakeonwlan: add new service to release notes
Date: Sat, 21 Aug 2021 10:47:03 +0000
Message-ID: <135063.patch.1a84dfb92c34@nixpkgs.nixlore.dev>
In-Reply-To: <135063@nixpkgs.nixlore.dev>
References: <135063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135063/commits/1a84dfb92c346342f6ff0f1f2c734f4a18b6a2e3
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2205.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 13089b1f8668..142e3f9e1aa6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -272,6 +272,14 @@
           <link linkend="opt-services.tetrd.enable">services.tetrd</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>wakeonwlan</literal>, a service to enable Wake on
+          Wireless LAN similar to the <literal>wakeonlan</literal>
+          service for ethernet Wake on LAN. Available as
+          <link linkend="opt-services.wakeonwlan.interfaces">services.wakeonwlan</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/mbrubeck/agate">agate</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index e5960e0794eb..c270e1d24e87 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -79,6 +79,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [tetrd](https://tetrd.app), share your internet connection from your device to your PC and vice versa through a USB cable. Available at [services.tetrd](#opt-services.tetrd.enable).
 
+- `wakeonwlan`, a service to enable Wake on Wireless LAN similar to the `wakeonlan` service for ethernet Wake on LAN. Available as [services.wakeonwlan](#opt-services.wakeonwlan.interfaces).
+
 - [agate](https://github.com/mbrubeck/agate), a very simple server for the Gemini hypertext protocol. Available as [services.agate](options.html#opt-services.agate.enable).
 
 - [ArchiSteamFarm](https://github.com/JustArchiNET/ArchiSteamFarm), a C# application with primary purpose of idling Steam cards from multiple accounts simultaneously. Available as [services.archisteamfarm](options.html#opt-services.archisteamfarm.enable).

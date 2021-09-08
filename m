From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cloudflared-dns: add 21.11 release notes
Date: Wed, 08 Sep 2021 18:31:10 +0000
Message-ID: <137123.patch.8914da15cbf8@nixpkgs.nixlore.dev>
In-Reply-To: <137123@nixpkgs.nixlore.dev>
References: <137123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137123/commits/8914da15cbf80bced117d437631175748775a208
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 8 ++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md         | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 700ad741c003..d1660d55c37b 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -117,6 +117,14 @@
           <link xlink:href="options.html#opt-services.dex.enable">services.dex</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/cloudflare/cloudflared">cloudflared</link>,
+          a program which (among other things) can proxy and encrypt
+          traditional DNS requests using DNS-over-HTTPS. Available as
+          <link xlink:href="options.html#opt-services.cloudflared-dns">services.cloudflared-dns</link>
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/maxmind/geoipupdate">geoipupdate</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index ab1e94d59f18..cbe230a3fa2c 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -38,6 +38,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [dex](https://github.com/dexidp/dex), an OpenID Connect (OIDC) identity and OAuth 2.0 provider. Available at [services.dex](options.html#opt-services.dex.enable).
 
+- [cloudflared](https://github.com/cloudflare/cloudflared), a program which (among other things) can proxy and encrypt traditional DNS requests using DNS-over-HTTPS. Available as [services.cloudflared-dns](options.html#opt-services.cloudflared-dns)
+
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
 - [Kea](https://www.isc.org/kea/), ISCs 2nd generation DHCP and DDNS server suite. Available at [services.kea](options.html#opt-services.kea).

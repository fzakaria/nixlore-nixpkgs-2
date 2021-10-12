From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/cloudflared: ensure docbook is consistent with markdown
Date: Tue, 12 Oct 2021 05:36:48 +0000
Message-ID: <141330.patch.fba13ca5b815@nixpkgs.nixlore.dev>
In-Reply-To: <141330@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330/commits/fba13ca5b8151a90eae9776521b81141b8d79ce9
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2111.section.xml  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index c8eb83eb5de5..8845e5e32c75 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -344,6 +344,14 @@
           controller support.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/cloudflare/cloudflared">cloudflared</link>,
+          the Cloudflare Argo Tunnel client, which allows exposing local
+          services over the Cloudflare network. Available as
+          <link linkend="opt-services.cloudflared.enable">services.cloudflared</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">

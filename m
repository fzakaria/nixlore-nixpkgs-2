From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/docs: add note about services.xserver.libinput changes
Date: Sat, 26 Dec 2020 23:41:57 +0000
Message-ID: <107676.patch.a27a2ff9a360@nixpkgs.nixlore.dev>
In-Reply-To: <107676@nixpkgs.nixlore.dev>
References: <107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107676/commits/a27a2ff9a3605a9ddc740a3c3fa3d51392fde040
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2103.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 432de831cb67..c294520b8454 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -335,6 +335,13 @@ http://some.json-exporter.host:7979/probe?target=https://example.com/some/json/e
        official documentation</link> of the json_exporter.
      </para>
    </listitem>
+   <listitem>
+     <para>
+       All options inside <varname>services.xserver.libinput</varname> module now accepts <literal>null</literal>.
+       When set to <literal>null</literal> the option is not available in the resulting <literal>40-libinput.conf</literal>, using the default from X.org itself and allowing override using <xref linkend="opt-services.xserver.extraConfig" /> or <xref linkend="opt-services.xserver.inputClassSections" />.
+       Most options now defaults to <literal>null</literal>, so the behavior of libinput devices may be different from previous releases.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 

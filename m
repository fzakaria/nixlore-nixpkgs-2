From: "Jiehong Ma" <email@majiehong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add the removal of Python 3.5 to the 20.09 release notes (#95765)
Date: Fri, 09 Oct 2020 18:04:03 +0000
Message-ID: <100097.patch.63c77357334b@nixpkgs.nixlore.dev>
In-Reply-To: <100097@nixpkgs.nixlore.dev>
References: <100097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100097/commits/63c77357334b1c8c097889efe17d46feb383e653
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2009.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index 8135bb562c84..00248250752d 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -64,6 +64,12 @@
      Python 3 now defaults to Python 3.8 instead of 3.7.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     Python 3.5 has reached its upstream EOL at the end of September 2020: it
+     has been removed from the list of available packages.
+    </para>
+   </listitem>
    <listitem>
     <para>
      Two new options, <link linkend="opt-services.openssh.authorizedKeysCommand">authorizedKeysCommand</link>

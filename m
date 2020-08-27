From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup III
Date: Thu, 27 Aug 2020 03:01:46 +0000
Message-ID: <96424.patch.4185a80dce72@nixpkgs.nixlore.dev>
In-Reply-To: <96424@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424/commits/4185a80dce72baeb61f8f3d84e3477322c0ca08e
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/dockertools.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
index cbb149c7727b..9af24a25df0f 100644
--- a/doc/builders/images/dockertools.xml
+++ b/doc/builders/images/dockertools.xml
@@ -12,7 +12,7 @@
   <title>buildImage</title>
 
   <para>
-   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <emphasis>result</emphasis> is suitable for being loaded into the local image store with <command>docker load ./result</command> or even directly into an image registry (e.g. using <command>skopeo</command>).
+   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <emphasis>result</emphasis> is suitable for being loaded into the local image store with <command>docker load -i ./result</command> or even directly into an image registry (e.g. using <command>skopeo</command>).
   </para>
 
   <para>

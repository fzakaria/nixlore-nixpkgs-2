From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup
Date: Thu, 27 Aug 2020 03:01:44 +0000
Message-ID: <96424.patch.bb7c7e9cb306@nixpkgs.nixlore.dev>
In-Reply-To: <96424@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424/commits/bb7c7e9cb3065bd82421ee2c2629008766b856fc
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/dockertools.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
index d4e6bcdc658e..b744ed40f4a1 100644
--- a/doc/builders/images/dockertools.xml
+++ b/doc/builders/images/dockertools.xml
@@ -12,7 +12,7 @@
   <title>buildImage</title>
 
   <para>
-   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>*.tar.gz</literal> file of the <i>result</i> is suitable for being loaded into the (local) registry with <command>docker load</command>.
+   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the result is suitable for being loaded into the local image store with <command>docker load ./result</command> or even directly into an image registry (e.g. using <command>skopeo</command>).
   </para>
 
   <para>

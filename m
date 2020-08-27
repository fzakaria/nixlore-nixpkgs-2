From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc: fix wording on dockertools
Date: Thu, 27 Aug 2020 03:01:43 +0000
Message-ID: <96424.patch.09bc3a4047c5@nixpkgs.nixlore.dev>
In-Reply-To: <96424@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424/commits/09bc3a4047c5378c86b80c50094126f4f41b7f22
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replaces https://github.com/NixOS/nixpkgs/pull/96421
---
 doc/builders/images/dockertools.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
index 126698d0a9ed..d4e6bcdc658e 100644
--- a/doc/builders/images/dockertools.xml
+++ b/doc/builders/images/dockertools.xml
@@ -12,7 +12,7 @@
   <title>buildImage</title>
 
   <para>
-   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the result is suitable for being loaded in Docker with <command>docker load</command>.
+   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>*.tar.gz</literal> file of the <i>result</i> is suitable for being loaded into the (local) registry with <command>docker load</command>.
   </para>
 
   <para>

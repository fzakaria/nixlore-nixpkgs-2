From: "Jake Gillberg" <jake.gillberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/doc/manual/configuration/gpu-accel.xml
Date: Wed, 02 Sep 2020 15:52:57 +0000
Message-ID: <96960.patch.c8d430a1e2bf@nixpkgs.nixlore.dev>
In-Reply-To: <96960@nixpkgs.nixlore.dev>
References: <96960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96960/commits/c8d430a1e2bf5a754d4bbaa50cfdfb84a1f8a691
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 nixos/doc/manual/configuration/gpu-accel.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
index 31c719ad275a..0228768bf55c 100644
--- a/nixos/doc/manual/configuration/gpu-accel.xml
+++ b/nixos/doc/manual/configuration/gpu-accel.xml
@@ -100,8 +100,8 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        support. For example, for Gen8 and later GPUs, the following
        configuration can be used:
 
-	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = with pkgs; [
-  intel-compute-runtime
+	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
+  pkgs.intel-compute-runtime
 ];</programlisting>
 
       </para>

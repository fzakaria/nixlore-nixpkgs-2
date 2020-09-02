From: "Jake Gillberg" <jake.gillberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add `with pkgs;` to snippet
Date: Wed, 02 Sep 2020 15:52:56 +0000
Message-ID: <96960.patch.bdf50ae8906d@nixpkgs.nixlore.dev>
In-Reply-To: <96960@nixpkgs.nixlore.dev>
References: <96960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96960/commits/bdf50ae8906db2abada6453b1055f82048964e3e
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/gpu-accel.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
index 251e5c26ba44..31c719ad275a 100644
--- a/nixos/doc/manual/configuration/gpu-accel.xml
+++ b/nixos/doc/manual/configuration/gpu-accel.xml
@@ -100,7 +100,7 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
        support. For example, for Gen8 and later GPUs, the following
        configuration can be used:
 
-	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
+	      <programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = with pkgs; [
   intel-compute-runtime
 ];</programlisting>
 

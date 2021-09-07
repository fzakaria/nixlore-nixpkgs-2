From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos: improve indentation in nixos/doc/manual/configuration/gpu-accel.chapter.md
Date: Tue, 07 Sep 2021 08:29:22 +0000
Message-ID: <136970.patch.2d466c7adc2d@nixpkgs.nixlore.dev>
In-Reply-To: <136970@nixpkgs.nixlore.dev>
References: <136970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136970/commits/2d466c7adc2daa950290467f245b2d24a36231f6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/gpu-accel.chapter.md | 34 +++++++++----------
 .../configuration/gpu-accel.chapter.xml       | 30 ++++++++--------
 2 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
index fd7b772c452b..08b6af5d98ae 100644
--- a/nixos/doc/manual/configuration/gpu-accel.chapter.md
+++ b/nixos/doc/manual/configuration/gpu-accel.chapter.md
@@ -56,8 +56,8 @@ enables OpenCL support:
 
 ```nix
 hardware.opengl.extraPackages = [
-         rocm-opencl-icd
-       ];
+  rocm-opencl-icd
+];
 ```
 
 ### Intel {#sec-gpu-accel-opencl-intel}
@@ -77,8 +77,8 @@ configuration can be used:
 
 ```nix
 hardware.opengl.extraPackages = [
-        intel-compute-runtime
-      ];
+  intel-compute-runtime
+];
 ```
 
 ## Vulkan {#sec-gpu-accel-vulkan}
@@ -144,19 +144,19 @@ A specific driver can be forced as follows:
 
 ```nix
 hardware.opengl.extraPackages = [
-         pkgs.amdvlk
-       ];
-
-       # To enable Vulkan support for 32-bit applications, also add:
-       hardware.opengl.extraPackages32 = [
-         pkgs.driversi686Linux.amdvlk
-       ];
-
-       # Force radv
-       environment.variables.AMD_VULKAN_ICD = "RADV";
-       # Or
-       environment.variables.VK_ICD_FILENAMES =
-         "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
+  pkgs.amdvlk
+];
+
+# To enable Vulkan support for 32-bit applications, also add:
+hardware.opengl.extraPackages32 = [
+  pkgs.driversi686Linux.amdvlk
+];
+
+# Force radv
+environment.variables.AMD_VULKAN_ICD = "RADV";
+# Or
+environment.variables.VK_ICD_FILENAMES =
+  "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
 ```
 
 ## Common issues {#sec-gpu-accel-common-issues}
diff --git a/nixos/doc/manual/from_md/configuration/gpu-accel.chapter.xml b/nixos/doc/manual/from_md/configuration/gpu-accel.chapter.xml
index 28fb86d57a50..8e780c5dee95 100644
--- a/nixos/doc/manual/from_md/configuration/gpu-accel.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/gpu-accel.chapter.xml
@@ -64,8 +64,8 @@ Platform Vendor      Advanced Micro Devices, Inc.
       </para>
       <programlisting language="bash">
 hardware.opengl.extraPackages = [
-         rocm-opencl-icd
-       ];
+  rocm-opencl-icd
+];
 </programlisting>
     </section>
     <section xml:id="sec-gpu-accel-opencl-intel">
@@ -87,8 +87,8 @@ hardware.opengl.extraPackages = [
       </para>
       <programlisting language="bash">
 hardware.opengl.extraPackages = [
-        intel-compute-runtime
-      ];
+  intel-compute-runtime
+];
 </programlisting>
     </section>
   </section>
@@ -164,19 +164,19 @@ GPU1:
       </para>
       <programlisting language="bash">
 hardware.opengl.extraPackages = [
-         pkgs.amdvlk
-       ];
+  pkgs.amdvlk
+];
 
-       # To enable Vulkan support for 32-bit applications, also add:
-       hardware.opengl.extraPackages32 = [
-         pkgs.driversi686Linux.amdvlk
-       ];
+# To enable Vulkan support for 32-bit applications, also add:
+hardware.opengl.extraPackages32 = [
+  pkgs.driversi686Linux.amdvlk
+];
 
-       # Force radv
-       environment.variables.AMD_VULKAN_ICD = &quot;RADV&quot;;
-       # Or
-       environment.variables.VK_ICD_FILENAMES =
-         &quot;/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json&quot;;
+# Force radv
+environment.variables.AMD_VULKAN_ICD = &quot;RADV&quot;;
+# Or
+environment.variables.VK_ICD_FILENAMES =
+  &quot;/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json&quot;;
 </programlisting>
     </section>
   </section>

From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add Hippocratic License v3.0
Date: Fri, 07 Jul 2023 10:49:47 +0000
Message-ID: <242035.patch.68a3f565fbae@nixpkgs.nixlore.dev>
In-Reply-To: <242035@nixpkgs.nixlore.dev>
References: <242035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242035/commits/68a3f565fbae452dea16cc600be1876164fad475
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ee71488263a9..599e8ee53c93 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -657,6 +657,13 @@ in mkLicense lset) ({
     redistributable = true;
   };
 
+  hl3 = {
+    fullName = "Hippocratic License v3.0";
+    url = "https://firstdonoharm.dev/version/3/0/core.txt";
+    free = false;
+    redistributable = true;
+  };
+
   issl = {
     fullName = "Intel Simplified Software License";
     url = "https://software.intel.com/en-us/license/intel-simplified-software-license";

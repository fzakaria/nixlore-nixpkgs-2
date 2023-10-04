From: "mirrorwitch" <mirrorwitch@transmom.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licenses: add Anti-Capitalist Software License v1.4
Date: Wed, 04 Oct 2023 16:56:43 +0000
Message-ID: <259030.patch.f30c6636932e@nixpkgs.nixlore.dev>
In-Reply-To: <259030@nixpkgs.nixlore.dev>
References: <259030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259030/commits/f30c6636932e8911d2be35e28bcb1938936b3f21
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 615a6b388153..a4deabc48a49 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -30,6 +30,14 @@ in mkLicense lset) ({
     fullName = "Abstyles License";
   };
 
+  acsl14 = {
+    fullName = "Anti-Capitalist Software License v1.4";
+    url = "https://anticapitalist.software/";
+    /* restrictions on corporations apply for both use and redistribution */
+    free = false;
+    redistributable = false;
+  };
+
   afl20 = {
     spdxId = "AFL-2.0";
     fullName = "Academic Free License v2.0";

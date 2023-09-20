From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add inria-zelus
Date: Wed, 20 Sep 2023 23:17:04 +0000
Message-ID: <256411.patch.79dc25b48dde@nixpkgs.nixlore.dev>
In-Reply-To: <256411@nixpkgs.nixlore.dev>
References: <256411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256411/commits/79dc25b48dde3af3a4b21323713cd21f90803fa7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 0fd641085374..980cce8712b2 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -615,6 +615,12 @@ in mkLicense lset) ({
     free     = false;
   };
 
+  inria-zelus = {
+    fullName = "INRIA Non-Commercial License Agreement for the Zélus compiler";
+    url = "https://github.com/INRIA/zelus/raw/829f2b97cba93b0543a9ca0272269e6b8fdad356/LICENSE";
+    free = false;
+  };
+
   ipa = {
     spdxId = "IPA";
     fullName = "IPA Font License";

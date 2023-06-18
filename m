From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] licenses: add CC-BY-SA-2.0
Date: Sun, 18 Jun 2023 17:46:24 +0000
Message-ID: <238456.patch.e4fdd4e6aedd@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456/commits/e4fdd4e6aedded3653ff39873fc8dee7279ae8ca
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5b9b9c6f7696..0b3a8eeb9e85 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -300,6 +300,11 @@ in mkLicense lset) ({
     fullName = "Creative Commons Attribution Share Alike 1.0";
   };
 
+  cc-by-sa-20 = {
+    spdxId = "CC-BY-SA-2.0";
+    fullName = "Creative Commons Attribution Share Alike 2.0";
+  };
+
   cc-by-sa-25 = {
     spdxId = "CC-BY-SA-2.5";
     fullName = "Creative Commons Attribution Share Alike 2.5";

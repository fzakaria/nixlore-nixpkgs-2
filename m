From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] licenses: add LPPL-1.0
Date: Sun, 18 Jun 2023 17:46:20 +0000
Message-ID: <238456.patch.24c524f89d6e@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456/commits/24c524f89d6e2ce76742a4b883bf1a48b8e60e13
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 491c4f39bf22..8ad6608f718a 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -707,6 +707,11 @@ in mkLicense lset) ({
     url = "https://opensource.franz.com/preamble.html";
   };
 
+  lppl1 = {
+    spdxId = "LPPL-1.0";
+    fullName = "LaTeX Project Public License v1.0";
+  };
+
   lppl12 = {
     spdxId = "LPPL-1.2";
     fullName = "LaTeX Project Public License v1.2";

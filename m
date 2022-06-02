From: "Matthew Penner" <me@matthewp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add Elastic-2.0
Date: Thu, 02 Jun 2022 22:38:33 +0000
Message-ID: <176009.patch.469cb2a76ab3@nixpkgs.nixlore.dev>
In-Reply-To: <176009@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009/commits/469cb2a76ab380424ac578630e1df684ec54fff4
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://spdx.org/licenses/Elastic-2.0.html>
<https://github.com/elastic/elasticsearch/blob/master/licenses/ELASTIC-LICENSE-2.0.txt>
---
 lib/licenses.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4fa6d6abc7a7..6e17efdcb039 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -312,6 +312,16 @@ in mkLicense lset) ({
     free = false;
   };
 
+  elastic20 = {
+    spdxId = "Elastic-2.0";
+    fullName = "Elastic License 2.0";
+    url = "https://github.com/elastic/elasticsearch/blob/master/licenses/ELASTIC-LICENSE-2.0.txt";
+    free = false;
+    # https://www.elastic.co/licensing/elastic-license/faq#can-you-summarize-what-is-allowed-with-the-elastic-license-2.0=
+    # "The license allows the free right to use, modify, create derivative works, and redistribute" ...
+    redistributable = true;
+  };
+
   epl10 = {
     spdxId = "EPL-1.0";
     fullName = "Eclipse Public License 1.0";

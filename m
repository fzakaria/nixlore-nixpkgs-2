From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] licenses: add AAL
Date: Fri, 15 Oct 2021 23:59:36 +0000
Message-ID: <141822.patch.b3c88b76a8ff@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822/commits/b3c88b76a8ff1fec38f8c016f40479ec56ad22ca
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d305001a5c19..ed6f07612995 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -25,6 +25,11 @@ in mkLicense lset) ({
    * add it to this list. The URL mentioned above is a good source for inspiration.
    */
 
+  aal = {
+    spdxId = "AAL";
+    fullName = "Attribution Assurance License";
+  };
+
   abstyles = {
     spdxId = "Abstyles";
     fullName = "Abstyles License";

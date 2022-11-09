From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] licenses: add AAL
Date: Wed, 09 Nov 2022 13:36:24 +0000
Message-ID: <200379.patch.ac8d5abf9e1f@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379/commits/ac8d5abf9e1fb88e58d21620c4e07f4fef0b60bb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f22d1401410b..80b04b2186fe 100644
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

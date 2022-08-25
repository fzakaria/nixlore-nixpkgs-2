From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add CAL-1.0
Date: Thu, 25 Aug 2022 07:41:45 +0000
Message-ID: <188265.patch.60cf98b0677b@nixpkgs.nixlore.dev>
In-Reply-To: <188265@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265/commits/60cf98b0677b080109fd4affa8b965a24d1a5ac4
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 6eeba6588be1..6e3154b8a21e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -169,6 +169,11 @@ in mkLicense lset) ({
     free = false;
   };
 
+  cal10 = {
+    fullName = "Cryptographic Autonomy License version 1.0 (CAL-1.0)";
+    url = "https://opensource.org/licenses/CAL-1.0";
+  };
+
   capec = {
     fullName = "Common Attack Pattern Enumeration and Classification";
     url = "https://capec.mitre.org/about/termsofuse.html";

From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add cc-by-nc-20
Date: Sun, 09 Jul 2023 14:09:10 +0000
Message-ID: <242480.patch.2f454ae0efac@nixpkgs.nixlore.dev>
In-Reply-To: <242480@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480/commits/2f454ae0efac26a47168adf76b4896321b12ce69
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 599e8ee53c93..6b916188286e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -282,6 +282,12 @@ in mkLicense lset) ({
     free = false;
   };
 
+  cc-by-nc-20 = {
+    spdxId = "CC-BY-NC-2.0";
+    fullName = "Creative Commons Attribution Non Commercial 2.0 Unported";
+    free = false;
+  };
+
   cc-by-nc-30 = {
     spdxId = "CC-BY-NC-3.0";
     fullName = "Creative Commons Attribution Non Commercial 3.0 Unported";

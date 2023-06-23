From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Licenses: Add Sustainable Use License
Date: Fri, 23 Jun 2023 20:21:19 +0000
Message-ID: <239455.patch.5ff8df5584e0@nixpkgs.nixlore.dev>
In-Reply-To: <239455@nixpkgs.nixlore.dev>
References: <239455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239455/commits/5ff8df5584e06d8682a9490cbe4c107047f309b6
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c7e5b14a37c0..a92e8e0792e5 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -995,6 +995,14 @@ in mkLicense lset) ({
     url = "https://github.com/thestk/stk/blob/master/LICENSE";
   };
 
+  sustainableUse = {
+    shortName = "sustainable";
+    fullName = "Sustainable Use License";
+    url = "https://github.com/n8n-io/n8n/blob/master/LICENSE.md";
+    free = false;
+    redistributable = false; # only free to redistribute "for non-commercial purposes"
+  };
+
   tsl = {
     shortName = "TSL";
     fullName = "Timescale License Agreegment";

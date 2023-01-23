From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] pkg-config-data.json: Add version
Date: Mon, 23 Jan 2023 17:17:28 +0000
Message-ID: <212282.patch.811bf8ade022@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/811bf8ade022b34148a5b71242ca1a713865c7fa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/pkg-config/pkg-config-data.json | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index c0b6e49b48a0..ba8d6e7b821e 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -1,4 +1,8 @@
 {
+  "version": {
+    "major": 0,
+    "minor": 1
+  },
   "modules": {
     "IL": {
       "attrPath": [

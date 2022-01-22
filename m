From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.licenses: add Imlib2
Date: Sat, 22 Jan 2022 18:01:49 +0000
Message-ID: <156187.patch.3ec5a9f36b37@nixpkgs.nixlore.dev>
In-Reply-To: <156187@nixpkgs.nixlore.dev>
References: <156187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156187/commits/3ec5a9f36b37774542fd49a75649b32f6bf3c540
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d305001a5c19..d07a6449b8fa 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -460,6 +460,11 @@ in mkLicense lset) ({
     spdxId = "imagemagick";
   };
 
+  imlib2 = {
+    spdxId = "Imlib2";
+    fullName = "Imlib2 License";
+  };
+
   inria-compcert = {
     fullName  = "INRIA Non-Commercial License Agreement for the CompCert verified compiler";
     url       = "https://compcert.org/doc/LICENSE.txt";

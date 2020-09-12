From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: add Prosperity-3.0.0 license
Date: Sat, 12 Sep 2020 10:11:34 +0000
Message-ID: <97832.patch.5d7c7ba4c598@nixpkgs.nixlore.dev>
In-Reply-To: <97832@nixpkgs.nixlore.dev>
References: <97832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97832/commits/5d7c7ba4c598cd0ba92e8146413876ff8b934fb8
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8492cf2495b4..a704a6884c7d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -644,6 +644,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     url = "https://enterprise.dejacode.com/licenses/public/purdue-bsd";
   };
 
+  prosperity30 = {
+    fullName = "Prosperity-3.0.0";
+    free = false;
+    url = "https://prosperitylicense.com/versions/3.0.0.html";
+  };
+
   qhull = spdx {
     spdxId = "Qhull";
     fullName = "Qhull License";

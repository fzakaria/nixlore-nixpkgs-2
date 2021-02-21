From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-ca: 0.15.6 -> 0.15.8
Date: Sun, 21 Feb 2021 05:00:34 +0000
Message-ID: <113872.patch.99631769ae0a@nixpkgs.nixlore.dev>
In-Reply-To: <113872@nixpkgs.nixlore.dev>
References: <113872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113872/commits/99631769ae0a290f7b8259b2cca1dcfcbe57c66d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index f3c9990a3c74..e89fe23e22b3 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "step-ca";
-  version = "0.15.6";
+  version = "0.15.8";
 
   src = fetchFromGitHub {
     owner = "smallstep";
     repo = "certificates";
     rev = "v${version}";
-    sha256 = "0n26692ph4q4cmrqammfazmx1k9p2bydwqc57q4hz5ni6jd31zbz";
+    sha256 = "sha256-pDnQlRcUbp63AW9XM9tJ7kpiki21ceQdyEBcGIH6a40=";
   };
 
-  vendorSha256 = "0w0phyqymcg2h2jjasxmkf4ryn4y1bqahcy94rs738cqr5ifyfbg";
+  vendorSha256 = "sha256-WDZhXxS7gqgmnZiafnJhw66EbhjPfL9AHvo3OtJI1D4=";
 
   nativeBuildInputs = [ pkg-config ];
 

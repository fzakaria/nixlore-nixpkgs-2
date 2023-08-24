From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galer: use sri hash
Date: Thu, 24 Aug 2023 13:37:00 +0000
Message-ID: <251168.patch.4230be04b63c@nixpkgs.nixlore.dev>
In-Reply-To: <251168@nixpkgs.nixlore.dev>
References: <251168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251168/commits/4230be04b63c7f04004d61ff65a7f35c430895ac
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/galer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/galer/default.nix b/pkgs/tools/security/galer/default.nix
index d64b47bfdaf60..bfe7cb18d1eb7 100644
--- a/pkgs/tools/security/galer/default.nix
+++ b/pkgs/tools/security/galer/default.nix
@@ -11,10 +11,10 @@ buildGoModule rec {
     owner = "dwisiswant0";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1923071rk078mqk5mig45kcrr58ni02rby3r298myld7j9gfnylb";
+    hash = "sha256-i3rrXpKnUV9REnn4lQWIFpWc2SzkxVomruiAmcMBQ6Q=";
   };
 
-  vendorSha256 = "0p5b6cp4ccvcjiy3g9brcwb08wxjbrpsza525fmx38wyyi0n0wns";
+  vendorHash = "sha256-2nJgQfSeo9GrK6Kor29esnMEFmd5pTd8lGwzRi4zq1w=";
 
   meta = with lib; {
     description = "Tool to fetch URLs from HTML attributes";

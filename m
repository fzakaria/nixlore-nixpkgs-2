From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] licenses: Remove unnecessary archive.org link for APSL-1.0
Date: Tue, 10 Jan 2023 23:43:30 +0000
Message-ID: <210125.patch.991a22a7d0aa@nixpkgs.nixlore.dev>
In-Reply-To: <210125@nixpkgs.nixlore.dev>
References: <210125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210125/commits/991a22a7d0aa93784370407fb2657f20f52c6dd3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SPDX has a copy of it, and the url gets overridden with the spdx.org one anyway.
---
 lib/licenses.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 52956e52afa6..6919859d6cb4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -81,7 +81,6 @@ in mkLicense lset) ({
   apsl10 = {
     spdxId = "APSL-1.0";
     fullName = "Apple Public Source License 1.0";
-    url = "https://web.archive.org/web/20040701000000*/http://www.opensource.apple.com/apsl/1.0.txt";
   };
 
   apsl20 = {

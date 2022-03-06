From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] lib.licenses: add an URL to explain public domain
Date: Sun, 06 Mar 2022 23:21:47 +0000
Message-ID: <163077.patch.e35b16fd4e86@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/e35b16fd4e86e5dc63b13a83676631ff572547b5
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Public domain is complicated as it is not exactly a license.
Add a reference explaining simply what it means.

More references for the curious reader:
* https://www.gnu.org/licenses/license-list.html#PublicDomain
* https://opensource.org/node/878
* http://linuxmafia.com/faq/Licensing_and_Law/public-domain.html
---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 6cf560c6a70f..392e9ff27b06 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -700,6 +700,7 @@ in mkLicense lset) ({
 
   publicDomain = {
     fullName = "Public Domain";
+    url = "https://opensource.org/faq#public-domain";
   };
 
   purdueBsd = {

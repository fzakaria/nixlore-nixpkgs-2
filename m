From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] move period
Date: Fri, 02 Dec 2022 15:48:13 +0000
Message-ID: <204132.patch.36a47d6b9ab3@nixpkgs.nixlore.dev>
In-Reply-To: <204132@nixpkgs.nixlore.dev>
References: <204132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204132/commits/36a47d6b9ab3132c89f4f9bf665b0c9541919f08
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 77949a8fbd62..3623f3133806 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -17,7 +17,7 @@ In the following is an example expression using `buildGoModule`, the following a
   In that case, rather than fetching the dependencies and vendoring them, the dependencies vendored in the source repo will be used.
 
   To avoid updating this field when dependencies change, run `go mod vendor` in your source repo and set `vendorHash = null;`  
-  To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build. ([more details here](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes))
+  To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build ([more details here](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes)).
 - `proxyVendor`: Fetches (go mod download) and proxies the vendor directory. This is useful if your code depends on c code and go mod tidy does not include the needed sources to build or if any dependency has case-insensitive conflicts which will produce platform dependant `vendorHash` checksums.
 
 ```nix

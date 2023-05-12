From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] vault-bin: 1.12.4 -> 1.12.5
Date: Fri, 12 May 2023 10:29:26 +0000
Message-ID: <231444.patch.38de6e1059d7@nixpkgs.nixlore.dev>
In-Reply-To: <231444@nixpkgs.nixlore.dev>
References: <231444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231444/commits/38de6e1059d7fe4c5cd109dfd75fe73059901fe5
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/vault-bin.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
index 2d3c86f369e2..5b9b4a3ee432 100644
--- a/pkgs/tools/security/vault/vault-bin.nix
+++ b/pkgs/tools/security/vault/vault-bin.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "1.12.4";
+  version = "1.12.5";
 
   src =
     let
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       sha256 = selectSystem {
-        x86_64-linux = "sha256-rUaEbLcCpgI79jAqRLIRVvne/Fpw/+d4N7VZf1e2x1w=";
-        aarch64-linux = "sha256-Qvw5LzuUWxLuYGro47jezmNB7JFyd2l9PQ8HISm/tUo=";
-        i686-linux = "sha256-XHGC4yCm+fs8V12yjCsunB0vC8zwRuRGJMJslgZ5HFY=";
-        x86_64-darwin = "sha256-N8mTiDI0VyfVm/mFUgSVPyMR5RgVeTlrVDPUXYEd6o4=";
-        aarch64-darwin = "sha256-vkotMh/PH109YxW3plTayR8LMMgUdsWhjUaKATdnOXg=";
+        x86_64-linux = "sha256-L6sdDh+xEHm2JDo/lR668LtavHJuKE7qHukW2mhgAQ0=";
+        aarch64-linux = "sha256-YUlhdZHJuCcK5EgGjyUSB/P5u+9Ye71L+S8y3kocnb8=";
+        i686-linux = "sha256-JqYKzJRPacOYXAMwcfjSKk9NhS9sywn5Aqk+Z7wJUt8=";
+        x86_64-darwin = "sha256-asQInbCHj9FVqVBoqGzamLsl9izw/cerq56Farpiipk=";
+        aarch64-darwin = "sha256-TfbHj/6QP/NBbfn/1+Y4N36k4rrrcGzvmMc1WivlM/g=";
       };
     in
     fetchzip {

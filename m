From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] perseus: mark broken for x86_64
Date: Mon, 30 May 2022 20:42:08 +0000
Message-ID: <175520.patch.0bc1c0abfa37@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/0bc1c0abfa375e1e3e70cb7daa3a59a0d01c176d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/perseus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/perseus/default.nix b/pkgs/applications/science/math/perseus/default.nix
index 4545203dacca..e0eef2f65280 100644
--- a/pkgs/applications/science/math/perseus/default.nix
+++ b/pkgs/applications/science/math/perseus/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    broken = stdenv.isx86_64;
     description = "The Persistent Homology Software";
     longDescription = ''
       Persistent homology - or simply, persistence - is an algebraic

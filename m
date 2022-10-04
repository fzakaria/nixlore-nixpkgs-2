From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fixup! fetchurl: add pname+version support
Date: Tue, 04 Oct 2022 14:03:02 +0000
Message-ID: <194425.patch.1fd6cf192a84@nixpkgs.nixlore.dev>
In-Reply-To: <194425@nixpkgs.nixlore.dev>
References: <194425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194425/commits/1fd6cf192a849c3ef9886ea34f7803991e8b127d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 72cfd20652b4..28d2519f4232 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -58,7 +58,6 @@ in
   name ? ""
 
   # for versioned downloads optionally take pname + version.
-  # if name is set that is preferred
 , pname ? ""
 , version ? ""
 

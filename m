From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] bonnmotion: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:18 +0000
Message-ID: <601527.patch.d57759c5ed3c@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/d57759c5ed3c8492bb2ce2a9b6d79fc7326133e2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonnmotion/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bo/bonnmotion/package.nix b/pkgs/by-name/bo/bonnmotion/package.nix
index 3e2cb250f4a1..e107cd9c836c 100644
--- a/pkgs/by-name/bo/bonnmotion/package.nix
+++ b/pkgs/by-name/bo/bonnmotion/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "16bjgr0hy6an892m5r3x9yq6rqrl11n91f9rambq5ik1cxjqarxw";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # The software has a non-standard install bash script which kind of works.
     # However, to make it fully functional, the automatically detection of the

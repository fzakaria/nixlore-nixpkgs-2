From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pipeline: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:36:28 +0000
Message-ID: <601561.patch.386e9091de4c@nixpkgs.nixlore.dev>
In-Reply-To: <601561@nixpkgs.nixlore.dev>
References: <601561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601561/commits/386e9091de4c9232a1bac051353cd1bb5ffa47cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeline/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 77a0cce350ef..6308df8a2223 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7L+iJQ0/JQqADCaGkJ048YT8ecUqi7kHoxHqJr5or4s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja

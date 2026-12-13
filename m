From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-podman: 133 -> 134
Date: Sun, 13 Dec 2026 16:10:18 +0000
Message-ID: <601912.patch.3bebbe9c14bf@nixpkgs.nixlore.dev>
In-Reply-To: <601912@nixpkgs.nixlore.dev>
References: <601912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601912/commits/3bebbe9c14bf05d734662617695704197e8bb8ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-podman/package.nix b/pkgs/by-name/co/cockpit-podman/package.nix
index 4cdc508f9dba..273572020569 100644
--- a/pkgs/by-name/co/cockpit-podman/package.nix
+++ b/pkgs/by-name/co/cockpit-podman/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit-podman";
-  version = "133";
+  version = "134";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit-podman";
     tag = finalAttrs.version;
-    hash = "sha256-RCMSfaCyKewIFQ7YB+VJVg6SfIFC3cw3Q7tmhNkDCCg=";
+    hash = "sha256-B6f4cMibAtaY6IXqaed5u627P53OCMF9T7TX25h8EY8=";
 
     fetchSubmodules = true;
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";

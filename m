From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eid-mw: add note about upstream version management
Date: Sat, 08 May 2021 21:59:38 +0000
Message-ID: <122247.patch.49acdd355f91@nixpkgs.nixlore.dev>
In-Reply-To: <122247@nixpkgs.nixlore.dev>
References: <122247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122247/commits/49acdd355f918efe7b3358cc71a7beb0f2a2a4d5
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/eid-mw/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
index 45774ea8a507..b84a7a2f22ef 100644
--- a/pkgs/tools/security/eid-mw/default.nix
+++ b/pkgs/tools/security/eid-mw/default.nix
@@ -20,6 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "eid-mw";
+  # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
   version = "5.0.21";
 
   src = fetchFromGitHub {

From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] os-agent: fix misspelled ldflags attribute
Date: Sun, 13 Dec 2026 11:56:21 +0000
Message-ID: <601813.patch.fccc728f3df5@nixpkgs.nixlore.dev>
In-Reply-To: <601813@nixpkgs.nixlore.dev>
References: <601813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601813/commits/fccc728f3df5051e13a254edf6c9997d7ac8e3e1
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5a9d1d9683aec15748b7be22b0a7d25c6a6a6964
---
 pkgs/by-name/os/os-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/os-agent/package.nix b/pkgs/by-name/os/os-agent/package.nix
index b3a5ad1f3f2b..b437cfc5b91f 100644
--- a/pkgs/by-name/os/os-agent/package.nix
+++ b/pkgs/by-name/os/os-agent/package.nix
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-HMf6K0TZzi3qXibPdeYLzrGdxPHrSxft+fCDzNChu/4=";
 
-  ldFlags = [
+  ldflags = [
     "-X main.version="
   ];
 

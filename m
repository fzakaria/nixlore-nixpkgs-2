From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Add changelog
Date: Tue, 13 Jun 2023 08:16:20 +0000
Message-ID: <237510.patch.3547c08f040a@nixpkgs.nixlore.dev>
In-Reply-To: <237510@nixpkgs.nixlore.dev>
References: <237510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237510/commits/3547c08f040ad234ab088f36c7c787680d6c0452
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/npm-check/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/npm-check/default.nix b/pkgs/development/tools/npm-check/default.nix
index f5d71af57eac..465a2eea8d72 100644
--- a/pkgs/development/tools/npm-check/default.nix
+++ b/pkgs/development/tools/npm-check/default.nix
@@ -23,6 +23,7 @@ buildNpmPackage rec {
   meta = with lib; {
     description = "Check for outdated, incorrect, and unused dependencies.";
     homepage = "https://github.com/dylang/npm-check";
+    changelog = "https://github.com/dylang/npm-check/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ maintainers.thomasjm ];
   };

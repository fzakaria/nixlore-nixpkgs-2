From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: drop lnl7 from rust maintainer list
Date: Mon, 03 Apr 2023 12:29:41 +0000
Message-ID: <224472.patch.cd3ee011231f@nixpkgs.nixlore.dev>
In-Reply-To: <224472@nixpkgs.nixlore.dev>
References: <224472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224472/commits/cd3ee011231f34f845ba0f91ca2c9b3303a868f0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS        | 2 +-
 maintainers/team-list.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 2477f507a0cc..4654518a0e80 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -132,7 +132,7 @@
 /pkgs/development/ruby-modules      @marsam
 
 # Rust
-/pkgs/development/compilers/rust @Mic92 @LnL7 @zowoq @winterqt @figsoda
+/pkgs/development/compilers/rust @Mic92 @zowoq @winterqt @figsoda
 /pkgs/build-support/rust @zowoq @winterqt @figsoda
 /doc/languages-frameworks/rust.section.md @zowoq @winterqt @figsoda
 
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 55d6fa72ec9c..31a296790181 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -718,7 +718,6 @@ with lib.maintainers; {
   rust = {
     members = [
       figsoda
-      lnl7
       mic92
       tjni
       winter

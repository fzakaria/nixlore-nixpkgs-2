From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: add figsoda to the vim team and codeowners
Date: Mon, 12 Dec 2022 19:34:49 +0000
Message-ID: <205824.patch.e270539dc6d5@nixpkgs.nixlore.dev>
In-Reply-To: <205824@nixpkgs.nixlore.dev>
References: <205824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205824/commits/e270539dc6d54df5d92b234f51c4648807fe7762
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS        | 4 ++--
 maintainers/team-list.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 41d539dd5f1d..303c430b8e57 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -224,10 +224,10 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/emacs-packages.nix              @adisbladis
 
 # Neovim
-/pkgs/applications/editors/neovim      @jonringer @teto
+/pkgs/applications/editors/neovim      @figsoda @jonringer @teto
 
 # VimPlugins
-/pkgs/applications/editors/vim/plugins         @jonringer
+/pkgs/applications/editors/vim/plugins         @figsoda @jonringer
 
 # VsCode Extensions
 /pkgs/applications/editors/vscode/extensions   @jonringer
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5e5a61875dbf..af6684a03f9e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -743,6 +743,7 @@ with lib.maintainers; {
 
   vim = {
     members = [
+      figsoda
       jonringer
       softinio
       teto

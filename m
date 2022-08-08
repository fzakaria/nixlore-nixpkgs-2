From: "CompEng0001" <40290417+CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixed typ0: shar to sha
Date: Mon, 08 Aug 2022 17:01:39 +0000
Message-ID: <185684.patch.06009040d319@nixpkgs.nixlore.dev>
In-Reply-To: <185684@nixpkgs.nixlore.dev>
References: <185684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185684/commits/06009040d3193fca5262ec36bee968bf070af15a
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index c3d2ebc1d4d7..769b3d5f4870 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1881,7 +1881,7 @@ let
           name = "Data Preview";
           publisher = "Random Fractal Inc";
           version = "2.3.0";
-          shar256 = "DaI1/6IMQ44HrBM9tc04DGZmdlLdk1lVVMkMCa6cMHA=";
+          sha256 = "DaI1/6IMQ44HrBM9tc04DGZmdlLdk1lVVMkMCa6cMHA=";
         };
         meta = with lib; {
           changelog = "https://github.com/RandomFractals/vscode-data-preview/blob/master/CHANGELOG.md";

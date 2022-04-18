From: "Andrew Abbott" <andrew@mirx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kakoune: Update plugin list
Date: Mon, 18 Apr 2022 01:13:41 +0000
Message-ID: <169140.patch.dd13d8c7e425@nixpkgs.nixlore.dev>
In-Reply-To: <169140@nixpkgs.nixlore.dev>
References: <169140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169140/commits/dd13d8c7e4256407829c0a206047d07814767a07
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some plugins I use, fixed the reference to one, and removed ones
that are no longer available.
---
 .../editors/kakoune/plugins/kakoune-plugin-names            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index a6cae7a4505b..84b83080c2d8 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -1,14 +1,14 @@
 repo,branch,alias
+adrusi/zig.kak,,
 alexherbo2/auto-pairs.kak,,
-alexherbo2/replace-mode.kak,,
-alexherbo2/sleuth.kak,,
 andreyorst/fzf.kak,,
 andreyorst/powerline.kak,,
+andreyorst/smarttab.kak,,
 basbebe/pandoc.kak,,
 danr/kakoune-easymotion,,
 Delapouite/kakoune-buffers,,
 Delapouite/kakoune-registers,,
-enricozb/tabs.kak@main,,
+enricozb/tabs.kak,,
 greenfork/active-window.kak,,
 kakoune-editor/kakoune-extra-filetypes,,
 kakounedotcom/connect.kak,,

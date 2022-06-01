From: "Paul Dettorer Hervot" <dettorer@dettorer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.markdown-preview-nvim: add a missing node dependency
Date: Wed, 01 Jun 2022 08:01:27 +0000
Message-ID: <175708.patch.9fa3f1721bfb@nixpkgs.nixlore.dev>
In-Reply-To: <175708@nixpkgs.nixlore.dev>
References: <175708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175708/commits/9fa3f1721bfb0bdf6685b81bb17f5ff504a4c4d9
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/markdown-preview-nvim/package.json       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
index a3900a91dffd..39d649be5de7 100644
--- a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
+++ b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
@@ -8,6 +8,7 @@
   "license": "MIT",
   "private": true,
   "dependencies": {
+    "@chemzqm/neovim": "5.7.9",
     "log4js": "3.0.6",
     "neovim": "4.2.1",
     "socket.io": "2.1.1",

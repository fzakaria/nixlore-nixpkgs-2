From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-blame-ignore-revs: fix commit hash
Date: Thu, 25 Aug 2022 10:15:29 +0000
Message-ID: <188277.patch.1307bb7a2ed8@nixpkgs.nixlore.dev>
In-Reply-To: <188277@nixpkgs.nixlore.dev>
References: <188277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188277/commits/1307bb7a2ed8bf45995a7a73a84c56a0f5044962
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #184931 was merged by rebasing, the commit hash changed.
---
 .git-blame-ignore-revs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 9564ce907fee..bf350b0cf8b3 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -38,4 +38,4 @@ d08ede042b74b8199dc748323768227b88efcf7c
 d1c1a0c656ccd8bd3b25d3c4287f2d075faf3cf3
 
 # fix indentation in meteor default.nix
-f76b359e4a55267ddd4e9e149e7cc13ae5cad98a
+a37a6de881ec4c6708e6b88fd16256bbc7f26bbd

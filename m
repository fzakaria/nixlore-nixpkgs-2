From: "Corbin Simpson" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/datasette-publish-fly/default.nix
Date: Thu, 02 Sep 2021 16:20:18 +0000
Message-ID: <136484.patch.19b8e4c85a48@nixpkgs.nixlore.dev>
In-Reply-To: <136484@nixpkgs.nixlore.dev>
References: <136484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136484/commits/19b8e4c85a486517f5fe0fdad74976aa9fdad8bb
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../development/python-modules/datasette-publish-fly/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/datasette-publish-fly/default.nix b/pkgs/development/python-modules/datasette-publish-fly/default.nix
index 62893e90aeab..0c4bd9e381d6 100644
--- a/pkgs/development/python-modules/datasette-publish-fly/default.nix
+++ b/pkgs/development/python-modules/datasette-publish-fly/default.nix
@@ -2,7 +2,6 @@
 , fetchFromGitHub
 , lib
 , datasette
-, flyctl
 , pytestCheckHook
 , pytest-asyncio
 , sqlite-utils

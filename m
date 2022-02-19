From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: fix build
Date: Sat, 19 Feb 2022 18:59:49 +0000
Message-ID: <160937.patch.db095fda6fd1@nixpkgs.nixlore.dev>
In-Reply-To: <160937@nixpkgs.nixlore.dev>
References: <160937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160937/commits/db095fda6fd12a9b4cb826523acbdd8366e597af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error-stack-parser 2.0.7 broke it:
https://github.com/stacktracejs/error-stack-parser/pull/54#commitcomment-66531802
---
 .../deltachat-desktop/package.json            |    2 +-
 .../node-packages/node-packages.nix           | 5597 ++++++-----------
 2 files changed, 2093 insertions(+), 3506 deletions(-)

[nixlore: this patch is 464188 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/package.json b/pkgs/applications/networking/instant-messengers/deltachat-desktop/package.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/db095fda6fd12a9b4cb826523acbdd8366e597af.patch

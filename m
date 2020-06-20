From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] travis: drop sudo
Date: Sat, 20 Jun 2020 11:10:54 +0000
Message-ID: <91160.patch.26d3f54be8b8@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/26d3f54be8b822964f6d488bdba595032d3f1a33
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index df72947038f4..4035b2993525 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,3 +1,2 @@
 language: nix
-sudo: true # needed by the nix install
 script: tests/eval.sh

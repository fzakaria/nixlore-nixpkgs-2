From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] travis: fixup after 8d578a53d600153bc02f26cb3c80cf7bc9845ea6
Date: Sat, 20 Jun 2020 11:10:53 +0000
Message-ID: <91160.patch.0939f0c48c1e@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/0939f0c48c1e6afde9ea193802b443d2414b8e84
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 3471081b2121..df72947038f4 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -1,3 +1,3 @@
 language: nix
 sudo: true # needed by the nix install
-script: ./tests/eval-test.sh
+script: tests/eval.sh

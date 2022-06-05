From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-blame-ignore-revs: add python format commit
Date: Sun, 05 Jun 2022 12:01:05 +0000
Message-ID: <176386.patch.6f7704ada4cc@nixpkgs.nixlore.dev>
In-Reply-To: <176386@nixpkgs.nixlore.dev>
References: <176386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176386/commits/6f7704ada4ccf0aa47a56c5b6dc1dcc16000918c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 4a581f9dcea3..c34d5b88536b 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -30,3 +30,6 @@
 
 # nixos: fix module paths in rename.nix
 d08ede042b74b8199dc748323768227b88efcf7c
+
+# fix indentation in mk-python-derivation.nix
+d1c1a0c656ccd8bd3b25d3c4287f2d075faf3cf3

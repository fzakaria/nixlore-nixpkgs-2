From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add .nixos-test-history produced by test driver
Date: Sun, 01 Oct 2023 18:56:59 +0000
Message-ID: <258456.patch.8125d29599bb@nixpkgs.nixlore.dev>
In-Reply-To: <258456@nixpkgs.nixlore.dev>
References: <258456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258456/commits/8125d29599bb5991f60576e5ed90e62a028ed73b
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index b23460ec9198..f0807473f06b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -5,6 +5,7 @@
 .\#*
 \#*\#
 .idea/
+.nixos-test-history
 .vscode/
 outputs/
 result-*

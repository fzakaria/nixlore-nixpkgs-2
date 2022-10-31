From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add emacs "swap files"
Date: Mon, 31 Oct 2022 17:10:50 +0000
Message-ID: <198810.patch.e691cae38e95@nixpkgs.nixlore.dev>
In-Reply-To: <198810@nixpkgs.nixlore.dev>
References: <198810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198810/commits/e691cae38e954f8d90ae63f732f18fb3f387f81d
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index e2df971a5289..b1018d44b833 100644
--- a/.gitignore
+++ b/.gitignore
@@ -2,6 +2,8 @@
 ,*
 .*.swp
 .*.swo
+.\#*
+\#*\#
 .idea/
 .vscode/
 outputs/

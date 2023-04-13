From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/.gitignore: add media
Date: Thu, 13 Apr 2023 19:31:52 +0000
Message-ID: <226062.patch.756e220e1eb7@nixpkgs.nixlore.dev>
In-Reply-To: <226062@nixpkgs.nixlore.dev>
References: <226062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226062/commits/756e220e1eb71ca1bb7210b82ae694ab62c7a9a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files are generated when you run `nix-shell --command make`
and are likely to be committed by accident.  Let's help people avoid
that.
---
 doc/.gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/.gitignore b/doc/.gitignore
index e532ed0eb9c8..b08285995f66 100644
--- a/doc/.gitignore
+++ b/doc/.gitignore
@@ -8,3 +8,4 @@ manual-full.xml
 out
 result
 result-*
+media

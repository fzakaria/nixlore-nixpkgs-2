From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.faker: add myself (mbalatsko) as mainatiner
Date: Thu, 05 Oct 2023 16:05:08 +0000
Message-ID: <259210.patch.73b45501175e@nixpkgs.nixlore.dev>
In-Reply-To: <259210@nixpkgs.nixlore.dev>
References: <259210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259210/commits/73b45501175e5f12a0316018a502563d094da5e5
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/faker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index 1cf483d0dc5e..42de7539a633 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     homepage = "https://faker.readthedocs.io";
     changelog = "https://github.com/joke2k/faker/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ lovek323 ];
+    maintainers = with maintainers; [ lovek323 mbalatsko ];
   };
 }

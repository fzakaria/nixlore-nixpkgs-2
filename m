From: "Philippe Nguyen" <nphilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.watermark: init at 2.2.0
Date: Sat, 06 Nov 2021 15:29:20 +0000
Message-ID: <144892.patch.63b0683011ed@nixpkgs.nixlore.dev>
In-Reply-To: <144892@nixpkgs.nixlore.dev>
References: <144892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144892/commits/63b0683011ed6cb1034922158e91c8342e2c88f8
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watermark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/watermark/default.nix b/pkgs/development/python-modules/watermark/default.nix
index 6f187b4f32ce..2bbb281f081b 100644
--- a/pkgs/development/python-modules/watermark/default.nix
+++ b/pkgs/development/python-modules/watermark/default.nix
@@ -35,4 +35,4 @@ buildPythonPackage rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ nphilou ];
   };
-}
\ No newline at end of file
+}

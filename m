From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yeshup: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:12:56 +0000
Message-ID: <601585.patch.1c095d7acdcd@nixpkgs.nixlore.dev>
In-Reply-To: <601585@nixpkgs.nixlore.dev>
References: <601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601585/commits/1c095d7acdcd4aa75c05338f2354cfb787d4b81a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yeshup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ye/yeshup/package.nix b/pkgs/by-name/ye/yeshup/package.nix
index 6b3fbdef9afe..5bb111e9a7d7 100644
--- a/pkgs/by-name/ye/yeshup/package.nix
+++ b/pkgs/by-name/ye/yeshup/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
     rev = "5461a8f957c686ccd0240be3f0fd8124d7381b08";
     sha256 = "1wwbc158y46jsmdi1lp0m3dlbr9kvzvwxfvzj6646cpy9d6h21v9";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   installPhase = ''
     mkdir -p $out/bin

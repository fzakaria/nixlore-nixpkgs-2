From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib.formats: fix tomlkit output
Date: Mon, 18 Apr 2022 07:18:05 +0000
Message-ID: <169171.patch.9233d3357911@nixpkgs.nixlore.dev>
In-Reply-To: <169171@nixpkgs.nixlore.dev>
References: <169171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169171/commits/9233d3357911600683263a64cf346e84d5ac07c5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/formats.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 6ace13044b4c..aa51e2c5842b 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -165,6 +165,7 @@ in runBuildTests {
 
       [attrs]
       foo = "foo"
+
       [level1.level2.level3]
       level4 = "deep"
     '';

From: "May" <may@theghostsip.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix test
Date: Wed, 06 Sep 2023 08:43:20 +0000
Message-ID: <253595.patch.d8ee65c18ecc@nixpkgs.nixlore.dev>
In-Reply-To: <253595@nixpkgs.nixlore.dev>
References: <253595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253595/commits/d8ee65c18ecc78b9578cd6216a9db66dde421e9f
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index ca97cea0930a..4c15908eab19 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -46,4 +46,4 @@ python3Packages.buildPythonPackage rec {
     platforms = platforms.linux;
     maintainers = [ maintainers.Technical27 ];
   };
-}
\ No newline at end of file
+}

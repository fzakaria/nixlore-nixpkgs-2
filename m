From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] auto-cpufreq: replace repo=pname
Date: Mon, 02 Oct 2023 23:13:18 +0000
Message-ID: <258684.patch.4d09b46ed9ad@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/4d09b46ed9adc085eea832305e856846bbc44e0f
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 71294dfe6135..1f6a268c45f8 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -16,7 +16,7 @@ python3Packages.buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
-    repo = pname;
+    repo = "auto-cpufreq";
     rev = "v${version}";
     hash = "sha256-lwimP4+qRFNQN+uHSFJHdkXYREWGwtoEc7U+bN5TDcc=";
   };

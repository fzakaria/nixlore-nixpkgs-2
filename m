From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] vulkan-tools-lunarg: 1.3.250 -> 1.3.257
Date: Sun, 16 Jul 2023 08:22:20 +0000
Message-ID: <243780.patch.2b9305b82791@nixpkgs.nixlore.dev>
In-Reply-To: <243780@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780/commits/2b9305b8279116a35b9c7528bfaa143e01135d62
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-tools-lunarg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
index 8dec2e5130e7..a9947c40a85b 100644
--- a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
+++ b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools-lunarg";
-  version = "1.3.250";
+  version = "1.3.257";
 
   src = fetchFromGitHub {
    owner = "LunarG";
    repo = "VulkanTools";
    rev = "v${version}";
-   hash = "sha256-oI2ITvciuE/f8ojFpIwcH+HnYCasz43nKkER3wJxX+c=";
+   hash = "sha256-I3H47DCxVlbHjl+2plmqIJdgnpXfnGESJgrsZ8CcmD0=";
    fetchSubmodules = true;
  };
 

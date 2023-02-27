From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogs: 0.12.10 -> 0.12.11
Date: Mon, 27 Feb 2023 17:45:42 +0000
Message-ID: <218655.patch.71154150095b@nixpkgs.nixlore.dev>
In-Reply-To: <218655@nixpkgs.nixlore.dev>
References: <218655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218655/commits/71154150095b84f4df43d37443efdea3b2c8199f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-32174 and CVE-2022-2024

https://github.com/gogs/gogs/releases/tag/v0.12.11
---
 pkgs/applications/version-management/gogs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 0549169ed1b6..8c3008f43a62 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -8,16 +8,16 @@ with lib;
 
 buildGoModule rec {
   pname = "gogs";
-  version = "0.12.10";
+  version = "0.12.11";
 
   src = fetchFromGitHub {
     owner = "gogs";
     repo = "gogs";
     rev = "v${version}";
-    sha256 = "sha256-EFGC94aIMW7AYJpgaHBT4W7BjXd+oijMqQPH40rIvlg=";
+    sha256 = "sha256-r3XOrAH2hmxsEcORdRwyZRZp3ShVk6DmBm1C+jG4tyU=";
   };
 
-  vendorSha256 = "sha256-5AnQ7zF2UK1HNoyr6gwFdVv+KMJEGkjKPpDEpUXckUg=";
+  vendorSha256 = "sha256-xJf9BvFeSlc97RclckxCwhziyeg/vtD/Na5X50Cw2Zo=";
 
   subPackages = [ "." ];
 

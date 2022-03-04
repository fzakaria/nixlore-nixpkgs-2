From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add comitium to top-level packages
Date: Fri, 04 Mar 2022 09:50:38 +0000
Message-ID: <162740.patch.f7f5258af156@nixpkgs.nixlore.dev>
In-Reply-To: <162740@nixpkgs.nixlore.dev>
References: <162740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162740/commits/f7f5258af156178b73ee246d44d13bae3eeff852
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 048df57d6a2c..51c095038675 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -305,6 +305,8 @@ with pkgs;
 
   comedilib = callPackage ../development/libraries/comedilib {  };
 
+  comitium = callPackage ../pkgs/applications/networking/feedreaders/comitium { };
+
   commitlint = nodePackages."@commitlint/cli";
 
   commit-formatter = callPackage ../applications/version-management/commit-formatter { };

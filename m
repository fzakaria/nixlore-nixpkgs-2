From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update doc/builders/special/darwin-builder.section.md
Date: Mon, 03 Apr 2023 14:05:45 +0000
Message-ID: <224480.patch.a39a43e5ff12@nixpkgs.nixlore.dev>
In-Reply-To: <224480@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480/commits/a39a43e5ff12f481d100bbb2feed0fb91f162cbe
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gabriella Gonzalez <GenuineGabriella@gmail.com>
---
 doc/builders/special/darwin-builder.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index 942d23427379..f8bf877fb53c 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -100,7 +100,7 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
               hostName = "ssh://builder@localhost";
               system = linuxSystem;
               maxJobs = 4;
-              supportedFeatures = [ "kvm" "benchmark" "bigparallel" ];
+              supportedFeatures = [ "kvm" "benchmark" "big-parallel" ];
             }];
 
             launchd.daemons.darwin-builder = {

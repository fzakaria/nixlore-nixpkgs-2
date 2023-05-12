From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] dartHooks.dartFixupHook: Add trailing newline
Date: Fri, 12 May 2023 14:45:16 +0000
Message-ID: <231483.patch.98a7a5edd36d@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483/commits/98a7a5edd36d91b906558536f73239e709b36feb
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/hooks/dart-fixup-hook.sh        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
index dd96ab374860..c5a9bedd0665 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
@@ -29,4 +29,4 @@ dartFixupHook() {
     echo "Finished dartFixupHook"
 }
 
-postFixupHooks+=(dartFixupHook)
\ No newline at end of file
+postFixupHooks+=(dartFixupHook)

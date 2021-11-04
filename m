From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] arrow-cpp: sort
Date: Thu, 04 Nov 2021 12:53:23 +0000
Message-ID: <144610.patch.87425d82ee6f@nixpkgs.nixlore.dev>
In-Reply-To: <144610@nixpkgs.nixlore.dev>
References: <144610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144610/commits/87425d82ee6f84f6d28aeda9294a4d108a103532
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 8b044257227a..7145421d5fe1 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -198,8 +198,8 @@ stdenv.mkDerivation rec {
         "TestS3FS.OpenOutputStreamSyncWrites"
         "TestS3FSGeneric.*"
       ] ++ lib.optionals enableGcs [
-        "GcsIntegrationTest.*"
         "GcsFileSystem.FileSystemCompare"
+        "GcsIntegrationTest.*"
       ];
     in
     lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";

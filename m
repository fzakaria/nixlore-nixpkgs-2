From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arrow-cpp: glob TestS3FSGeneric tests
Date: Fri, 05 Nov 2021 21:27:21 +0000
Message-ID: <144800.patch.ab269d980ef8@nixpkgs.nixlore.dev>
In-Reply-To: <144800@nixpkgs.nixlore.dev>
References: <144800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144800/commits/ab269d980ef8ceee260de027c3e28b7eda421daa
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/arrow-cpp/default.nix           | 23 +------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 2edfdc43f3f4..1ede4ced5071 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -182,28 +182,7 @@ stdenv.mkDerivation rec {
         "TestS3FS.OpenOutputStreamDestructorSyncWrites"
         "TestS3FS.OpenOutputStreamMetadata"
         "TestS3FS.OpenOutputStreamSyncWrites"
-        "TestS3FSGeneric.CopyFile"
-        "TestS3FSGeneric.CreateDir"
-        "TestS3FSGeneric.DeleteDir"
-        "TestS3FSGeneric.DeleteDirContents"
-        "TestS3FSGeneric.DeleteFile"
-        "TestS3FSGeneric.DeleteFiles"
-        "TestS3FSGeneric.DeleteRootDirContents"
-        "TestS3FSGeneric.GetFileInfo"
-        "TestS3FSGeneric.GetFileInfoAsync"
-        "TestS3FSGeneric.GetFileInfoGenerator"
-        "TestS3FSGeneric.GetFileInfoSelector"
-        "TestS3FSGeneric.GetFileInfoSelectorWithRecursion"
-        "TestS3FSGeneric.GetFileInfoVector"
-        "TestS3FSGeneric.MoveFile"
-        "TestS3FSGeneric.OpenInputFile"
-        "TestS3FSGeneric.OpenInputFileAsync"
-        "TestS3FSGeneric.OpenInputFileWithFileInfo"
-        "TestS3FSGeneric.OpenInputStream"
-        "TestS3FSGeneric.OpenInputStreamAsync"
-        "TestS3FSGeneric.OpenInputStreamWithFileInfo"
-        "TestS3FSGeneric.OpenOutputStream"
-        "TestS3FSGeneric.SpecialChars"
+        "TestS3FSGeneric.*"
       ];
     in
     lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";

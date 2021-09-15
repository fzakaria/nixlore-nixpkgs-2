From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 12:10:31 +0000
Message-ID: <137998.c919962895@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-919962895
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git lfs env
git-lfs/2.13.3 (2.13.3; linux amd64; go 1.16.8; git v2.13.3)
git version 2.32.0

LocalWorkingDir=/tmp/test
LocalGitDir=/tmp/test/.git
LocalGitStorageDir=/tmp/test/.git
LocalMediaDir=/tmp/test/.git/lfs/objects
LocalReferenceDirs=
TempDir=/tmp/test/.git/lfs/tmp
ConcurrentTransfers=8
TusTransfers=false
BasicTransfersOnly=false
SkipDownloadErrors=false
FetchRecentAlways=false
FetchRecentRefsDays=7
FetchRecentCommitsDays=0
FetchRecentRefsIncludeRemotes=true
PruneOffsetDays=3
PruneVerifyRemoteAlways=false
PruneRemoteName=origin
LfsStorageDir=/tmp/test/.git/lfs
AccessDownload=none
AccessUpload=none
DownloadTransfers=basic,lfs-standalone-file
UploadTransfers=basic,lfs-standalone-file
GIT_EXEC_PATH=/nix/store/jjfwqyd8b99b22w3sh815ynbmrkgr805-git-2.32.0/libexec/git-core
git config filter.lfs.process = "git-lfs filter-process"
git config filter.lfs.smudge = "git-lfs smudge -- %f"
git config filter.lfs.clean = "git-lfs clean -- %f"
```

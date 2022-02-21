From: "max-wittig" <max-wittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.7.0 -> 14.8.0
Date: Mon, 21 Feb 2022 13:17:42 +0000
Message-ID: <161225.c1046870844@nixpkgs.nixlore.dev>
In-Reply-To: <161225@nixpkgs.nixlore.dev>
References: <161225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161225#issuecomment-1046870844
X-GitHub-Login: max-wittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhmm I just get this trace. Any ideas? @bachp @zimbatm 

```sh
unpacking sources
unpacking source archive /nix/store/zdvn6sr5mny56g9hrzpij337g99z9x26-source
source root is source
patching sources
applying patch /nix/store/7sxhc3zli9khr3915g7bncb04d276b8b-fix-shell-path.patch
patching file shells/bash.go
configuring
building
go/src/gitlab.com/gitlab-org/gitlab-runner/cache/gcs/adapter.go:9:2: cannot find package "cloud.google.com/go/storage" in any of:
        /nix/store/a2m476dmim68g082fcia3wrbrzhhfgmv-go-1.17.7/share/go/src/cloud.google.com/go/storage (from $GOROOT)
        /build/go/src/cloud.google.com/go/storage (from $GOPATH)
go/src/gitlab.com/gitlab-org/gitlab-runner/cache/azure/azure.go:10:2: cannot find package "github.com/Azure/azure-storage-blob-go/azblob" in any of:
        /nix/store/a2m476dmim68g082fcia3wrbrzhhfgmv-go-1.17.7/share/go/src/github.com/Azure/azure-storage-blob-go/azblob (from $GOROOT)
        /build/go/src/github.com/Azure/azure-storage-blob-go/azblob (from $GOPATH)
...
```

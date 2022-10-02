From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] docker: 20.10.17 -> 20.10.18
Date: Sun, 02 Oct 2022 14:58:03 +0000
Message-ID: <193197.c1264662927@nixpkgs.nixlore.dev>
In-Reply-To: <193197@nixpkgs.nixlore.dev>
References: <193197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193197#issuecomment-1264662927
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moby does not build for me anymore, this PR seems related.
```
unpacking sources
unpacking source archive /nix/store/q3k4bpldzb0czi0khsjy4i7yks83515k-source
source root is source
patching sources
applying patch /nix/store/qkphsxhsrny1zivc87knb15cafb1i5n7-buildkit-zfs.patch
patching file daemon/graphdriver/zfs/zfs.go
patching script interpreter paths in hack/make.sh hack/make/
hack/make.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash"
hack/make/test-integration-cli: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash"
hack/make/test-integration: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash"
hack/make/build-integration-test-binary: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash"
configuring
building

Removing bundles/

---> Making bundle: dynbinary (in bundles/dynbinary)
Building: bundles/dynbinary-daemon/dockerd-20.10.18
GOOS="linux" GOARCH="amd64" GOARM=""
# github.com/docker/docker/vendor/archive/tar
.gopath/src/github.com/docker/docker/vendor/archive/tar/common.go:541:32: undefined: any
.gopath/src/github.com/docker/docker/vendor/archive/tar/strconv.go:204:15: undefined: strings.Cut
.gopath/src/github.com/docker/docker/vendor/archive/tar/strconv.go:254:20: undefined: strings.Cut
.gopath/src/github.com/docker/docker/vendor/archive/tar/strconv.go:276:13: undefined: strings.Cut
```

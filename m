From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.2 -> 14.5.0
Date: Mon, 29 Nov 2021 13:20:23 +0000
Message-ID: <147848.c981628530@nixpkgs.nixlore.dev>
In-Reply-To: <147848@nixpkgs.nixlore.dev>
References: <147848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147848#issuecomment-981628530
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test failed with exit code 1.

```
mak@build-worker-01:~/nixpkgs $ nix build -f nixos/tests/gitlab.nix 
error: builder for '/nix/store/51gfinfcc61k8qg561q91p7zk2iv9cz9-gitaly-14.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > gitlab.com/gitlab-org/gitaly/v14/internal/blackbox
       > gitlab.com/gitlab-org/gitaly/v14/cmd/gitaly-blackbox
       > Building subPackage ./cmd/gitaly-debug
       > gitlab.com/gitlab-org/gitaly/v14/cmd/gitaly-debug
       > Building subPackage ./cmd/gitaly-git2go
       > github.com/libgit2/git2go/v32
       > # github.com/libgit2/git2go/v32
       > vendor/github.com/libgit2/git2go/v32/Build_system_static.go:12:3: error: #error "Invalid libgit2 version; this git2go supports libgit2 between v1.2.0 and v1.2.0"
       >    12 | # error "Invalid libgit2 version; this git2go supports libgit2 between v1.2.0 and v1.2.0"
       >       |   ^~~~~
       For full logs, run 'nix log /nix/store/51gfinfcc61k8qg561q91p7zk2iv9cz9-gitaly-14.5.0.drv'.
error: 1 dependencies of derivation '/nix/store/7kk5y5bn8xcgd9n1qnzx6zbh9l6k8f4d-gitlab-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q4y948fhv8mw2bzwf0gckddhgv89r9p6-unit-gitaly.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b88crm9683vb8sqfbqhw3l2wrlgprfn0-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m7aknchyafbq8jkrm3f0y0y2v7yjilwd-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b47f9wn692mdfakyh2937w6bpgpwp00j-nixos-system-gitlab-22.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/df70kfjjg256ysql5ll0b67yk086dh2d-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cac8cig3qf1m8fqq8dvszmb8q03xqcib-nixos-test-driver-gitlab.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0r0pzwidb05l6w57j6sb5lfjjz7kjvij-vm-test-run-gitlab.drv' failed to build
```

Converting to draft. Contributions welcome! :)

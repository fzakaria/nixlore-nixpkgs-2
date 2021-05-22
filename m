From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.1 -> 1.5.2, use buildGoModule
Date: Sat, 22 May 2021 13:28:25 +0000
Message-ID: <123741.c846408488@nixpkgs.nixlore.dev>
In-Reply-To: <123741@nixpkgs.nixlore.dev>
References: <123741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123741#issuecomment-846408488
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I tried building with the latest commit in this PR and it works!

If I enable CRI-O with Kubernetes it doesn't, though. I imagine this should be a new issue?

```
[ERROR] ln: failed to create symbolic link '/nix/store/g7ar2bhk1csnpjdjjy9gcxf5p4kpjaif-etc/etc/cni/net.d/10-crio-bridge.conf': Permission denied
[ERROR] builder for '/nix/store/6ga819qvh93f8813aclnbbp31r503lw6-etc.drv' failed with exit code 1
```

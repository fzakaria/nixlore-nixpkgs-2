From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Thu, 28 Apr 2022 23:01:08 +0000
Message-ID: <148618.c1112730329@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112730329
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

87d34a6b8982e901b8e50096b8e79ebc0e66cda0 plus this plus #170826 

```
nix@moore:/nix/nixpkgs$ uname -a
Linux moore 5.10.10+ #1 SMP Sun Jan 31 16:08:49 PST 2021 x86_64 GNU/Linux
nix@moore:/nix/nixpkgs$ nix-build . -A pkgsCross.aarch64-multiplatform.gtk3
/nix/store/yhyz45f6wg61rz4bpg99qjfqi6qbg9ig-gtk+3-aarch64-unknown-linux-gnu-3.24.33
```

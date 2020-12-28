From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.2 -> 2.1.3
Date: Mon, 28 Dec 2020 01:49:15 +0000
Message-ID: <106433.c751546040@nixpkgs.nixlore.dev>
In-Reply-To: <106433@nixpkgs.nixlore.dev>
References: <106433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106433#issuecomment-751546040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000
>
> > Fails to build on darwin:
> > ```
> > ../src/SMESH/SMESH_MeshEditor.cpp:6968:22: error: non-constant-expression cannot be narrowed from type 'std::__1::list<const SMDS_MeshNode *, std::__1::allocator<const SMDS_MeshNode *> >::size_type' (aka 'unsigned long') to 'int' in initializer list [-Wc++11-narrowing]
> > builder for '/nix/store/gf8zlz8whvc4jlvrjcs1bylmkl3kshf1-smesh-6.7.6.drv' failed with exit code 1
> > error: build of '/nix/store/m4bnq34jlbg03qp9mqfqq5p7v7ijirb8-inkcut-2.1.3.drv' failed
> > ```
>
> Could you test this again, since #106641 has been merged and this PR rebased on that?

PRs do not need to be rebased. nixpkgs-review always uses the latest master to merge the PR into.

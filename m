From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.2 -> 2.1.3
Date: Thu, 10 Dec 2020 07:52:29 +0000
Message-ID: <106433.c742334124@nixpkgs.nixlore.dev>
In-Reply-To: <106433@nixpkgs.nixlore.dev>
References: <106433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106433#issuecomment-742334124
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on darwin:
> 
> ```
> FAILED: src/CMakeFiles/SMESH.dir/SMESH/SMESH_MeshEditor.cpp.o
> ...
> builder for '/nix/store/gf8zlz8whvc4jlvrjcs1bylmkl3kshf1-smesh-6.7.6.drv' failed with exit code 1
> cannot build derivation '/nix/store/mshms86si8b8vwawivga0lw1lvhkk4bw-pythonocc-core-0.18.1.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/64v56fc0z0jnmbv57hwps8dzfh8pdnrj-python3.8-enamlx-0.4.3.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/m4bnq34jlbg03qp9mqfqq5p7v7ijirb8-inkcut-2.1.3.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/m4bnq34jlbg03qp9mqfqq5p7v7ijirb8-inkcut-2.1.3.drv' failed
> ```

That's a failure with an upstream dependency (smesh) unrelated to this PR AFAICS.

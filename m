From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: 0.36.0 -> 0.37.0
Date: Mon, 06 Sep 2021 18:50:46 +0000
Message-ID: <136918.c913810513@nixpkgs.nixlore.dev>
In-Reply-To: <136918@nixpkgs.nixlore.dev>
References: <136918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136918#issuecomment-913810513
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we might have to wait for a `numba` release to go along with this:
```
builder for '/nix/store/w096p9095xv3pn70qdkx3f9y572ar423-python3.9-numba-0.53.1.drv' failed with exit code 1; last 10 log lines:
  adding 'numba-0.53.1.dist-info/top_level.txt'
  adding 'numba-0.53.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/numba-0.53.1/dist /build/numba-0.53.1 
  Processing ./numba-0.53.1-cp39-cp39-linux_x86_64.whl
  ERROR: Could not find a version that satisfies the requirement llvmlite<0.37,>=0.36.0rc1 (from numba) (from versions: none)
  ERROR: No matching distribution found for llvmlite<0.37,>=0.36.0rc1
```

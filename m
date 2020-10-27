From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Tue, 27 Oct 2020 13:32:39 +0000
Message-ID: <101790.c717245829@nixpkgs.nixlore.dev>
In-Reply-To: <101790@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#issuecomment-717245829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails with my changes but much further down compiling:

```
7 warnings generated.
[ 87%] Linking CXX executable l2-uint8-range-search
7 warnings generated.
7 warnings generated.
[ 89%] Linking CXX executable ngt
[ 92%] Linking CXX executable cosine-float
[ 92%] Built target l2-uint8-range-search
[ 92%] Built target cosine-float
[ 92%] Built target ngt_exe
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/9ynaf0k66xjk59phgxmn7zf3nhz41nzk-NGT-v1.12.3-alpha.drv' failed with exit code 2
error: build of '/nix/store/9ynaf0k66xjk59phgxmn7zf3nhz41nzk-NGT-v1.12.3-alpha.drv' failed
```

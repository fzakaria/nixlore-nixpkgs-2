From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 1.4.0 -> 2.1.0
Date: Sun, 27 Aug 2023 11:26:56 +0000
Message-ID: <220579.c1694642079@nixpkgs.nixlore.dev>
In-Reply-To: <220579@nixpkgs.nixlore.dev>
References: <220579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220579#issuecomment-1694642079
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/rm209sfg1bscmqqdid9jd5kdal5aqxxn-python3.10-zxing_cpp-2.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > Using setuptoolsCheckPhase
       > unpacking sources
       > unpacking source archive /nix/store/89f94l1vfk27ydyfsh9r8ar46q45r34z-source
       > source root is source/wrappers/python
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/wrappers/python/zxing.cpp
       > patching sources
       > applying patch /nix/store/pmandvprp9lrlxmklh5xnyddia22isiq-use-nixpkgs-pybind11.patch
       > patching file CMakeLists.txt
       > Hunk #1 FAILED at 20.
       > 1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
       For full logs, run 'nix log /nix/store/rm209sfg1bscmqqdid9jd5kdal5aqxxn-python3.10-zxing_cpp-2.1.0.drv'.
```

~`python3Packages.zxing_cpp` should be added to passthru.tests~
Nvm, It's already there.

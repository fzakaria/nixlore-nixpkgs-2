From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 13:47:58 +0000
Message-ID: <254813.c1739239951@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1739239951
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind - Upstream indication is good reason to limit it. The build failing when I cross-compile for `armv7l-hf-multiplatform` is also good reason:

```
  CMake Error at CMakeLists.txt:93 (message):
    Unknown or unsupported processor: arm.  Override by setting
    OQS_PERMIT_UNSUPPORTED_ARCHITECTURE=ON
```

I also think this is ready to merge.

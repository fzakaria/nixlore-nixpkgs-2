From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: speed up build and enable system ffmpeg, libjpeg, and zlib
Date: Fri, 09 Oct 2020 23:22:59 +0000
Message-ID: <100110.c706441388@nixpkgs.nixlore.dev>
In-Reply-To: <100110@nixpkgs.nixlore.dev>
References: <100110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100110#issuecomment-706441388
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan in coming pull requests is to get Chromium to:
- Use only system libraries.
- [Build with LLD](https://lld.llvm.org/#performance). (Note the Chromium performance comparison)
- [Enable control flow integrity](https://www.chromium.org/developers/testing/control-flow-integrity).

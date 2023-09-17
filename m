From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add libcxxabi include flag for LLVM
Date: Sun, 17 Sep 2023 21:39:02 +0000
Message-ID: <255488.c1722575026@nixpkgs.nixlore.dev>
In-Reply-To: <255488@nixpkgs.nixlore.dev>
References: <255488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255488#issuecomment-1722575026
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to consider whether we should do this or

`install -m 644 ../../${pname}/include/__cxxabi_config.h "$dev/include"` in `libcxxabi` `postInstall`, were already copying `cxxabi.h` in there

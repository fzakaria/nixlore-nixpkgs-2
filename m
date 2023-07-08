From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Sat, 08 Jul 2023 08:08:47 +0000
Message-ID: <242202.c1626904957@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1626904957
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `pkgsStatic.hello` failed to evaluate on darwin, probably shouldn't `linkManPages llvmPackages.llvm-manpages` there? 🤔

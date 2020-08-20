From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use LLVM 10
Date: Thu, 20 Aug 2020 10:02:05 +0000
Message-ID: <93656.c677503646@nixpkgs.nixlore.dev>
In-Reply-To: <93656@nixpkgs.nixlore.dev>
References: <93656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93656#issuecomment-677503646
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future travelers: using LLVM 10 fixes "LLVM ERROR: Bad $ operand number" when using Rust's new `asm!` syntax. That took me a while to figure out.

Thank you @FRidh!

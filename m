From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Sun, 09 Jul 2023 19:30:40 +0000
Message-ID: <242202.c1627804588@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1627804588
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit to revert the GCC change since this PR addresses the issue generally for clang 11 on x86_64-darwin.

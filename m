From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Sun, 09 Jul 2023 19:23:03 +0000
Message-ID: <242202.c1627803068@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1627803068
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#242519 is the PR to fix the icu issue. I’m waiting on that PR because there are differences between x86_64-darwin and aarch64-darwin in how Libsystem and CF are built, which could cause unwanted paths in the output. I feel pretty confident, but I don’t want to mark it ready when x86_64-darwin could still be broken.

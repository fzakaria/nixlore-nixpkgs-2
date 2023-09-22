From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Fri, 22 Sep 2023 12:40:19 +0000
Message-ID: <256590.c1731347333@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#issuecomment-1731347333
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LLVM 11 build failed in compiler-rt on aarch64-darwin. I could have reverted back to #123524, but it would be really nice to have parity between both architectures. Fortunately, I was able to fix it by backporting some of the changes from the compiler-rt 16 derivation. It’s building again, and hopefully it should finish by this evening.

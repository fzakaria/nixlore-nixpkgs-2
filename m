From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.30.0 -> 1.31.0, bump bootstrap ldc to 1.30.0, bump LLVM to 14
Date: Wed, 01 Mar 2023 03:57:08 +0000
Message-ID: <218905.c1449293810@nixpkgs.nixlore.dev>
In-Reply-To: <218905@nixpkgs.nixlore.dev>
References: <218905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218905#issuecomment-1449293810
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to run `nixpkgs-review` (using `rev HEAD` or `pr 218905`) because it hangs on the first command: `git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0`. I shallow cloned the `nixpkgs` with depth 1. Could this be the issue?

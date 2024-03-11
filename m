From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Mon, 11 Mar 2024 05:15:35 +0000
Message-ID: <201591.c1987648871@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-1987648871
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In spite of the PR, this is still an issue for me:
```
$ clang -fuse-ld=lld  test.c
ld.lld: error: unable to find library -lunwind
ld.lld: error: unable to find library -lunwind
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

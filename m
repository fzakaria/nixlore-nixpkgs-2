From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tidy no longer include in llvm 13
Date: Wed, 24 Nov 2021 21:50:27 +0000
Message-ID: <147302.c978288949@nixpkgs.nixlore.dev>
In-Reply-To: <147302@nixpkgs.nixlore.dev>
References: <147302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147302#issuecomment-978288949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to build clang-tools like this:

```
(clang-tools.override { llvmPackages = llvmPackages_12; }) 
```

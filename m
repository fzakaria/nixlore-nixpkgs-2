From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:56:20 +0000
Message-ID: <133482.c896721204@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896721204
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One linker error I've missed before
```
perl5.32.1-Hash-SharedMem> Undefined symbols for architecture x86_64:
perl5.32.1-Hash-SharedMem>   "_HLBNzorFAJMYbPEjiEKkMFBaKqZMkqq", referenced from:
perl5.32.1-Hash-SharedMem>       _main in conftest1.o
perl5.32.1-Hash-SharedMem> ld: symbol(s) not found for architecture x86_64
perl5.32.1-Hash-SharedMem> clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
Not sure it's related.

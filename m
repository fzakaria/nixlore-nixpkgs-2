From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.18.2 -> 4.18.3
Date: Wed, 04 Nov 2020 14:36:21 +0000
Message-ID: <102615.c721768584@nixpkgs.nixlore.dev>
In-Reply-To: <102615@nixpkgs.nixlore.dev>
References: <102615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102615#issuecomment-721768584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that on Darwin, the cairo lines would be missing. Is it the case?

```
echo $NIX_CFLAGS_COMPILE|tr ' ' '\n'
-isystem
/nix/store/acbsjshd9mpq3hn9i1mj1l03jmc41828-libc++-7.1.0/include
-isystem
/nix/store/84507pkw9i7j3hc2dnc6nrzf10szmbzr-libc++abi-7.1.0/include
-isystem
/nix/store/r4np6gv2xaxr09l0mlviwq2sk1jadl8r-compiler-rt-7.1.0-dev/include
-iframework
/nix/store/4yfhzgb68xj7157b9qxxl8gr3v5q5nax-swift-corefoundation/Library/Frameworks
-isystem
/nix/store/acbsjshd9mpq3hn9i1mj1l03jmc41828-libc++-7.1.0/include
-isystem
/nix/store/84507pkw9i7j3hc2dnc6nrzf10szmbzr-libc++abi-7.1.0/include
-isystem
/nix/store/r4np6gv2xaxr09l0mlviwq2sk1jadl8r-compiler-rt-7.1.0-dev/include
-iframework
/nix/store/4yfhzgb68xj7157b9qxxl8gr3v5q5nax-swift-corefoundation/Library/Frameworks
```

Yes. If I add the grep back I get no output.

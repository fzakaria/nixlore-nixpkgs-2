From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] haskellPackages: update stackage and hackage
Date: Sun, 09 Oct 2022 17:05:30 +0000
Message-ID: <194600.c1272585377@nixpkgs.nixlore.dev>
In-Reply-To: <194600@nixpkgs.nixlore.dev>
References: <194600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194600#issuecomment-1272585377
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures:
```
Word8
         ✓ Integral (100 tests)
         ✓ Property (400 tests)
         ✓ Additive (300 tests)
         ✓ Multiplicative (400 tests)
           ✗ (x `div` y) * y + (x `mod` y) == x failed after 7 tests:
             use param: --seed 12563177286187018093
parameter 1 : 145
parameter 2 : 137
Property `a == b' failed where:
    a = 145 :: Word8
        ^^^^ ^^^^^^^
    b = 26 :: Word8
        ^^^^ ^^^^^^

         ✗ Divisible failed after 1 test
           use param: --seed 12563177286187018093

         ✓ Precedence (800 tests)
      Word16
         ✓ Integral (100 tests)
         ✓ Property (400 tests)
         ✓ Additive (300 tests)
         ✓ Multiplicative (400 tests)
           ✗ (x `div` y) * y + (x `mod` y) == x failed after 32 tests:
             use param: --seed 12563177286187018093
parameter 1 : 50577
parameter 2 : 42533
Property `a == b' failed where:
    a = 50577 :: Word16
        ^^  ^          
    b = 27574 :: Word16
        ^^  ^          

         ✗ Divisible failed after 1 test
           use param: --seed 12563177286187018093

         ✓ Precedence (800 tests)
```

I have a sneaking suspicion that this is an upstream bug in some way but I'm too sleepy right now to stare at arithmetic to figure out what went wrong.

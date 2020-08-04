From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Tue, 04 Aug 2020 22:08:14 +0000
Message-ID: <94680.c668848706@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-668848706
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm one of the `cmocka` unit tests fails for me:

```
[*] Execution cmocka Unit-Tests 
make: Entering directory '/build/source'
./test/unittests/unit_maybe_alloc
[==========] Running 5 test(s).
[ RUN      ] test_null_allocs
[       OK ] test_null_allocs
[ RUN      ] test_nonpow2_size
[       OK ] test_nonpow2_size
[ RUN      ] test_zero_size
)B
[-] PROGRAM ABORT : cannot grow to non-positive size
         Location : ck_maybe_grow(), include/alloc-inl.h:830
```

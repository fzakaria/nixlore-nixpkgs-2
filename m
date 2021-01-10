From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 10 Jan 2021 08:58:20 +0000
Message-ID: <108423.c757441419@nixpkgs.nixlore.dev>
In-Reply-To: <108423@nixpkgs.nixlore.dev>
References: <108423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108423#issuecomment-757441419
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libsForQt5.qgpgme checks fail: https://termbin.com/x0mm

is that because the update includes a bug, or because the tests in this package need fixing?
```
********* Start testing of CryptoConfigTest *********
Config: Using QtTest library 5.15.2, Qt 5.15.2 (x86_64-little_endian-lp64 shared (dynamic) release build; by GCC 10.2.0), unknown unknown
PASS   : CryptoConfigTest::initTestCase()
FAIL!  : CryptoConfigTest::testDefault() 'entry' returned FALSE. ()
   Loc: [t-config.cpp(66)]
PASS   : CryptoConfigTest::cleanupTestCase()
Totals: 2 passed, 1 failed, 0 skipped, 0 blacklisted, 77ms
********* Finished testing of CryptoConfigTest *********
FAIL: t-config
```

Note issue persists with gpgme-1.15.1.

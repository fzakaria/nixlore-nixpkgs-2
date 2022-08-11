From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc 2.6.6 doesn't build on darwin
Date: Thu, 11 Aug 2022 11:54:00 +0000
Message-ID: <172165.c1211888305@nixpkgs.nixlore.dev>
In-Reply-To: <172165@nixpkgs.nixlore.dev>
References: <172165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172165#issuecomment-1211888305
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current version builds just fine. There's one test failure instead:
```
********* Start testing of TestAutoType *********
Config: Using QtTest library 5.14.2, Qt 5.14.2 (x86_64-little_endian-lp64 shared (dynamic) release build; by Clang 11.1.0 )
PASS   : TestAutoType::initTestCase()
PASS   : TestAutoType::testInternal()
QFATAL : TestAutoType::testSingleAutoType() QWidget: Cannot create a QWidget without QApplication
FAIL!  : TestAutoType::testSingleAutoType() Received a fatal error.
   Loc: [Unknown file(0)]
Totals: 2 passed, 1 failed, 0 skipped, 0 blacklisted, 38ms
********* Finished testing of TestAutoType *********
```
I'll see if that's fixable...

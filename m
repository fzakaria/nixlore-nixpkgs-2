From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ell: disable tests on musl
Date: Sun, 19 Feb 2023 10:43:18 +0000
Message-ID: <217073.c1435953432@nixpkgs.nixlore.dev>
In-Reply-To: <217073@nixpkgs.nixlore.dev>
References: <217073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217073#issuecomment-1435953432
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ curl https://logs.nix.ci/logfile/nixos/nixpkgs.217048/f1d9f110-58f3-4686-bb81-a112e629e5b1 | grep -B40 "builder.*ell.*failed"
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
 37  101M   37 37.8M    0     0  14.3M      0  0:00:07  0:00:02  0:00:05 14.3MPASS: unit/test-pbkdf2
================================
   ell 0.55: ./test-suite.log
================================

# TOTAL: 40
# PASS:  39
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: unit/test-dbus-message-fds
================================

launching dbus-daemon
dbus-daemon process 8336 created
Disconnected from DBus
FAIL unit/test-dbus-message-fds (exit status: 134)

============================================================================
Testsuite summary for ell 0.55
============================================================================
# TOTAL: 40
# PASS:  39
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
make[3]: *** [Makefile:2131: test-suite.log] Error 1
make[2]: *** [Makefile:2239: check-TESTS] Error 2
make[1]: *** [Makefile:2744: check-am] Error 2
make: *** [Makefile:2746: check] Error 2
error: builder for '/nix/store/h23pqqqxlkpvfvvirjgx8cxrzdnprfw5-ell-0.55.drv' failed with exit code 2;


$ 
```

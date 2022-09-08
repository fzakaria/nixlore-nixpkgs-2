From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Thu, 08 Sep 2022 20:05:26 +0000
Message-ID: <182618.c1241177216@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1241177216
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtksourceview failed to compile
```
Making check in tests
make[1]: Entering directory '/build/gtksourceview-3.24.11/tests'
make  check-am
make[2]: Entering directory '/build/gtksourceview-3.24.11/tests'
make[2]: Nothing to be done for 'check-am'.
make[2]: Leaving directory '/build/gtksourceview-3.24.11/tests'
make[1]: Leaving directory '/build/gtksourceview-3.24.11/tests'
Making check in testsuite
make[1]: Entering directory '/build/gtksourceview-3.24.11/testsuite'
make  check-TESTS
make[2]: Entering directory '/build/gtksourceview-3.24.11/testsuite'
make[3]: Entering directory '/build/gtksourceview-3.24.11/testsuite'
PASS: test-buffer
PASS: test-buffer-input-stream
PASS: test-buffer-output-stream
PASS: test-completion-model
PASS: test-completion-words
PASS: test-encoding
PASS: test-file-loader
PASS: test-file-saver
PASS: test-iter
PASS: test-language
PASS: test-languagemanager
PASS: test-mark
PASS: test-printcompositor
PASS: test-regex
PASS: test-region
../test-driver: line 107: 15650 Trace/breakpoint trap   (core dumped) "$@" > $log_file 2>&1
FAIL: test-search-context
PASS: test-space-drawer
PASS: test-stylescheme
PASS: test-styleschememanager
PASS: test-undo-manager
PASS: test-utils
PASS: test-view
============================================================================
Testsuite summary for gtksourceview 3.24.11
============================================================================
# TOTAL: 22
# PASS:  21
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See testsuite/test-suite.log
Please report to http://bugzilla.gnome.org/enter_bug.cgi?product=gtksourceview
============================================================================
make[3]: *** [Makefile:1242: test-suite.log] Error 1
make[3]: Leaving directory '/build/gtksourceview-3.24.11/testsuite'
make[2]: *** [Makefile:1350: check-TESTS] Error 2
make[2]: Leaving directory '/build/gtksourceview-3.24.11/testsuite'
make[1]: *** [Makefile:1570: check-am] Error 2
make[1]: Leaving directory '/build/gtksourceview-3.24.11/testsuite'
make: *** [Makefile:644: check-recursive] Error 1
```

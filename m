From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 00:32:55 +0000
Message-ID: <215699.r1294324830@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#pullrequestreview-1294324830
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At least `texinfoInteractive` fails to build as:

```
XPASS: test_scripts/layout_formatting_fr_icons.sh
PASS: test_scripts/layout_formatting_epub.sh
PASS: test_scripts/layout_formatting.sh
PASS: test_scripts/layout_formatting_epub_nodes.sh
============================================================================
Testsuite summary for GNU Texinfo 7.0.2
============================================================================
# TOTAL: 144
# PASS:  112
# SKIP:  31
# XFAIL: 0
# FAIL:  0
# XPASS: 1
# ERROR: 0
============================================================================
See tp/tests/test-suite.log
Please report to bug-texinfo@gnu.org
============================================================================
```

AFAIU `XPASS` failure is unexpected.

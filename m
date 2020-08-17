From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Mon, 17 Aug 2020 13:00:42 +0000
Message-ID: <95689.c674866665@nixpkgs.nixlore.dev>
In-Reply-To: <95689@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#issuecomment-674866665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently having issues with the test suite and am looking for help. Reported the issue upstream at https://github.com/sopel-irc/sopel/issues/1926.

```
============================= test session starts ==============================
platform linux -- Python 3.8.5, pytest-5.4.3, py-1.8.2, pluggy-0.13.1 -- /nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/bin/python3.8
cachedir: .pytest_cache
rootdir: /build/sopel-7.0.6
plugins: sopel-7.0.6
collected 215 items / 1 error / 214 selected

==================================== ERRORS ====================================
_____________________ ERROR collecting sopel/test_tools.py _____________________
import file mismatch:
imported module 'sopel.test_tools' has this __file__ attribute:
  /nix/store/apl4l88a2vy1d7m6d46ncimcqgcz9xqa-python3.8-sopel-7.0.6/lib/python3.8/site-packages/sopel/test_tools.py
which is not the same as the test file we want to collect:
  /build/sopel-7.0.6/sopel/test_tools.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
=========================== short test summary info ============================
ERROR sopel/test_tools.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.07s ===============================
```

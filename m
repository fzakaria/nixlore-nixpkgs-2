From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 12:23:54 +0000
Message-ID: <102306.c720440150@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720440150
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/rfn6q5xvn2blk4qnaszxa5by133d0p7r-python2.7-pyelftools-unstable-2020-09-23.drv' failed with exit code 127; last 10 log lines:
  post-installation fixup
  strip is /nix/store/1h9ivag16gyysxjgfwq5dfk8w6g246g7-cctools-binutils-darwin-949.0.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/rhdah2asvp24cmp49p34jhmzgkvaxrsy-python2.7-pyelftools-unstable-2020-09-23/lib  /nix/store/rhdah2asvp24cmp49p34jhmzgkvaxrsy-python2.7-pyelftools-unstable-2020-09-23/bin
  patching script interpreter paths in /nix/store/rhdah2asvp24cmp49p34jhmzgkvaxrsy-python2.7-pyelftools-unstable-2020-09-23
  Rewriting #!/nix/store/ys6xv41f2lbi4mqnrp1b5v326545f6qc-python-2.7.18/bin/python2.7 to #!/nix/store/ys6xv41f2lbi4mqnrp1b5v326545f6qc-python-2.7.18
  wrapping `/nix/store/rhdah2asvp24cmp49p34jhmzgkvaxrsy-python2.7-pyelftools-unstable-2020-09-23/bin/readelf.py'...
  Executing pythonRemoveTestsDir
  Finished executing pythonRemoveTestsDir
  running install tests
  /nix/store/d61m18vxxwqshv4vik4jw3i7a9d3sflx-stdenv-darwin/setup: line 1309: patchelf: command not found
```

```
builder for '/nix/store/0n1nq502fdpxyaz1hqphz8vapx1cxk6y-python2.7-python-can-3.3.4.drv' failed with exit code 1; last 10 log lines:
      PytestUnknownMarkWarning,

  test/test_viewer.py::CanViewerTest::test_pack_unpack
  test/test_viewer.py::CanViewerTest::test_pack_unpack
  test/test_viewer.py::CanViewerTest::test_pack_unpack
    /private/tmp/nix-build-python2.7-python-can-3.3.4.drv-0/python-can-3.3.4/test/test_viewer.py:263: DeprecationWarning: integer argument expected, got float
      return struct_t.pack(*data)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ======== 1 failed, 151 passed, 21 skipped, 4 warnings in 23.25 seconds =========
```

```
builder for '/nix/store/acdvpx4lm78iz2yjk5wdyrgmss0vcvdj-perl5.32.0-Safe-Hole-0.14.drv' failed with exit code 255; last 10 log lines:
  no configure script, doing nothing
  building
  ld: unknown option: -mmacosx-version-min=10.12
  Warning: ExtUtils::CBuilder not installed or no compiler detected
  Proceeding with configuration, but compilation may fail during Build

  Created MYMETA.yml and MYMETA.json
  Creating new 'Build' script for 'Safe-Hole' version '0.14'
  Building Safe-Hole
  Error: no compiler detected to compile 'lib/Safe/Hole.c'.  Aborting
cannot build derivation '/nix/store/i231jgcc5ny0na46i2v54qxdni14faq4-perl5.32.0-String-Interpolate-0.32.drv': 1 dependencies couldn't be built
```

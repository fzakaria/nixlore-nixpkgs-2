From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.TestPerlTidy: 20200412 -> 20200930
Date: Sat, 24 Oct 2020 13:43:43 +0000
Message-ID: <101550.c715917220@nixpkgs.nixlore.dev>
In-Reply-To: <101550@nixpkgs.nixlore.dev>
References: <101550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101550#issuecomment-715917220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/sdy9qh6q1h9svqdl64zqjcj4342jmcsr-Test-PerlTidy-20200412.tar.gz
source root is Test-PerlTidy-20200412
setting SOURCE_DATE_EPOCH to timestamp 1586674761 of file Test-PerlTidy-20200412/xt/release/trailing-space.t
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching ./xt/release/trailing-space.t...
patching ./xt/author/pod-coverage.t...
patching ./xt/author/pod-syntax.t...
patching ./t/exclude_perltidy.t...
patching ./t/exclude_files.t...
patching ./t/is_file_tidy.t...
patching ./t/list_files.t...
patching ./t/perltidy.t...
patching ./t/critic.t...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Test::PerlTidy
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'Test-PerlTidy' version '20200412'
Building Test-PerlTidy
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/00-compile.t ........ 
t/00-compile.t ........ 1/1 
                             
t/00-compile.t ........ ok
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/critic.t ............ 
                             
t/critic.t ............ skipped: Set $ENV{TEST_AUTHOR} to a true value to run critic tests.
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/exclude_files.t ..... 
t/exclude_files.t ..... 1/1 
                             
t/exclude_files.t ..... ok
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/exclude_perltidy.t .. 
t/exclude_perltidy.t .. 1/7 
t/exclude_perltidy.t .. 2/7 
                             
t/exclude_perltidy.t .. ok
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/is_file_tidy.t ...... 
t/is_file_tidy.t ...... 1/3 
#   Failed test 't/tidy_file.txt'
#   at t/is_file_tidy.t line 17.

t/is_file_tidy.t ...... 3/3 
#   Failed test 'pass perltidy_options perltidyrc named param'
#   at t/is_file_tidy.t line 25.
# Looks like you failed 2 tests of 3.

                             
t/is_file_tidy.t ...... Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/3 subtests 
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/list_files.t ........ 
t/list_files.t ........ 1/1 
                             
t/list_files.t ........ ok
Can't exec "/bin/sh": No such file or directory at /nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/lib/perl5/5.32.0/Test/Harness.pm line 306.
t/perltidy.t .......... 
t/perltidy.t .......... 1/8 
t/perltidy.t .......... 2/8 
                             
t/perltidy.t .......... ok

Test Summary Report
-------------------
t/is_file_tidy.t    (Wstat: 512 Tests: 3 Failed: 2)
  Failed tests:  1, 3
  Non-zero exit status: 2
Files=7, Tests=21,  4 wallclock secs ( 0.05 usr  0.02 sys +  3.17 cusr  0.92 csys =  4.16 CPU)
Result: FAIL
Failed 1/7 test programs. 2/21 subtests failed.
```

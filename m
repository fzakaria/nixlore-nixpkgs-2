From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcouchbase: during the check phase, the build freezes
Date: Wed, 26 May 2021 10:28:08 +0000
Message-ID: <124479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124479
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
During the check phase, the build freezes:
```
Linking cbc -> cbc-mcversion
Linking cbc -> cbc-keygen
[100%] Built target cbc
running tests
check flags: SHELL=/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash VERBOSE=y test
Running tests...
/nix/store/yb03if8wrzdzd4f4rnmaxkj7mr58l0w5-cmake-3.19.7/bin/ctest --force-new-ctest-process
Test project /build/source/build
      Start  1: BUILD-TESTS
 1/10 Test  #1: BUILD-TESTS ......................   Passed  119.10 sec
      Start  2: check-select-nonio-tests
 2/10 Test  #2: check-select-nonio-tests .........   Passed    0.07 sec
      Start  3: check-select-rdb-tests
 3/10 Test  #3: check-select-rdb-tests ...........   Passed    0.01 sec
      Start  4: check-select-vbucket-tests
 4/10 Test  #4: check-select-vbucket-tests .......   Passed    0.03 sec
      Start  5: check-select-mc-tests
 5/10 Test  #5: check-select-mc-tests ............   Passed    0.01 sec
      Start  6: check-select-htparse-tests
 6/10 Test  #6: check-select-htparse-tests .......   Passed    0.01 sec
      Start  7: check-select-unit-tests
 7/10 Test  #7: check-select-unit-tests ..........   Passed    0.01 sec
      Start  8: check-select-sock-tests

```
I'm using the master branch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124479

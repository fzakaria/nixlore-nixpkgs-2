From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.phonopy: 2.13.1 -> 2.14.0
Date: Sat, 30 Apr 2022 21:31:53 +0000
Message-ID: <168104.c1114057292@nixpkgs.nixlore.dev>
In-Reply-To: <168104@nixpkgs.nixlore.dev>
References: <168104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168104#issuecomment-1114057292
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168104` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.atomman
- python39Packages.atomman

  4 packages built:

- python310Packages.phonopy
- python310Packages.sumo
- python39Packages.phonopy
- python39Packages.sumo
```console
error: builder for '/nix/store/q2ncsz8wfzbzprnxwxpw8q20ksyfh91i-python3.9-atomman-1.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_build_unit - Asserti...
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_set_and_get_in_units
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_set_literal - Assert...
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_scalar_model - Asser...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_0 - AssertionErr...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_180 - AssertionE...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_90 - AssertionEr...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_45 - AssertionEr...
       > =========== 8 failed, 66 passed, 4 deselected, 90 warnings in 6.97s ============
       For full logs, run 'nix log /nix/store/q2ncsz8wfzbzprnxwxpw8q20ksyfh91i-python3.9-atomman-1.4.4.drv'.
error: builder for '/nix/store/lwk7pdp6lv6n1cc62qpjkvr8cqmayvwq-python3.10-atomman-1.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_build_unit - Asserti...
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_set_and_get_in_units
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_set_literal - Assert...
       > FAILED tests/test_unitconvert.py::Test_unitconvert::test_scalar_model - Asser...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_0 - AssertionErr...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_180 - AssertionE...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_90 - AssertionEr...
       > FAILED tests/tools/test_vect_angle.py::Test_vect_angle::test_45 - AssertionEr...
       > =========== 8 failed, 66 passed, 4 deselected, 90 warnings in 7.08s ============
       For full logs, run 'nix log /nix/store/lwk7pdp6lv6n1cc62qpjkvr8cqmayvwq-python3.10-atomman-1.4.4.drv'.
error: 2 dependencies of derivation '/nix/store/6xvx2nkl18yd12xw8bpx3b4c6h1yljmw-review-shell.drv' failed to build
```

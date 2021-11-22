From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qiskit: 0.32.0 -> 0.32.1
Date: Mon, 22 Nov 2021 22:30:17 +0000
Message-ID: <147048.r813081641@nixpkgs.nixlore.dev>
In-Reply-To: <147048@nixpkgs.nixlore.dev>
References: <147048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147048#pullrequestreview-813081641
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I see failing tests of `qiskit-aqua`:

```bash
error: builder for '/nix/store/nh72xi92vw8wfckvv6p9p6h2q1yr06qq-python3.8-qiskit-aqua-0.9.5.drv' failed with exit code 1;
       last 10 log lines:
       > 18.46s call     test/aqua/test_rmg.py::TestRandomMatrixGenerator::test_random_unitary_3__1000_
       > 17.81s call     test/aqua/test_iqpe.py::TestIQPE::test_iqpe_3___QUBIT_OP_H2_WITH_2_QUBIT_REDUCTION____statevector_simulator___1__6__True_
       > 15.80s call     test/aqua/test_rmg.py::TestRandomMatrixGenerator::test_random_hermitian_3__1000_
       > 14.82s call     test/optimization/test_qaoa.py::TestQAOA::test_qaoa_qc_mixer_4
       > 11.16s call     test/aqua/test_amplitude_estimation_circuitfactory.py::TestBernoulli::test_statevector_07
       > 9.77s call     test/chemistry/test_bosonic_transformation.py::TestBosonicTransformation::test_with_numpy_minimum_eigensolver
       > =========================== short test summary info ============================
       > FAILED test/chemistry/test_driver_methods_fcidump.py::TestDriverMethodsFCIDump::test_lih
       > FAILED test/chemistry/test_driver_methods_fcidump.py::TestDriverMethodsFCIDump::test_lih_freeze_core
       > = 2 failed, 1494 passed, 278 skipped, 206 deselected, 5237 warnings in 728.55s (0:12:08) =
```

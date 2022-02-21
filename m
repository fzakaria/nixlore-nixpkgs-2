From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Mon, 21 Feb 2022 22:33:47 +0000
Message-ID: <156578.c1047272604@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1047272604
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
FAILED decomposition/tests/test_kernel_pca.py::test_kernel_pca_consistent_transform
FAILED decomposition/tests/test_kernel_pca.py::test_kernel_pca_raise_not_fitted_error
FAILED decomposition/tests/test_kernel_pca.py::test_32_64_decomposition_shape
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_pipeline_consistency]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_dtypes]
FAILED tests/test_common.py::test_check_n_features_in_after_fitting[KernelPCA()]
FAILED utils/tests/test_extmath.py::test_randomized_eigsh_reconst_low_rank[10-7]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_pickle]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_transformer_data_not_an_array]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimator_sparse_data]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_overwrite_params]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_fit_idempotent]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_fit_returns_self(readonly_memmap=True)]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_nan_inf]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_estimators_fit_returns_self]
FAILED utils/tests/test_extmath.py::test_randomized_eigsh_reconst_low_rank[100-80]
FAILED tests/test_common.py::test_estimators[KernelPCA()-check_transformer_general]
= 17 failed, 20108 passed, 1588 skipped, 57 xfailed, 38 xpassed, 6836 warnings in 136.58s (0:02:16) =
```

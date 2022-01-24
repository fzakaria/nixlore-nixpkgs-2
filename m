From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Mon, 24 Jan 2022 18:43:23 +0000
Message-ID: <156578.c1020423568@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1020423568
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scikit-learn tests are now crashing for me.

@ofborg build python3Packages.scikit-learn
```
[gw69] [100%] PASSED utils/tests/test_validation.py::test_num_features_errors_1d_containers[list-float] Fatal Python error: Segmentation fault

Current thread 0x00007ffff77dc740 (most recent call first):
<no Python frame>
Fatal Python error: Segmentation fault

Current thread 0x00007ffff77dc740 (most recent call first):
<no Python frame>


=================================== FAILURES ===================================
____________________ decomposition/tests/test_kernel_pca.py ____________________
[gw12] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw12' crashed while running 'decomposition/tests/test_kernel_pca.py::test_32_64_decomposition_shape'
____________________ decomposition/tests/test_kernel_pca.py ____________________
[gw11] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw11' crashed while running 'decomposition/tests/test_kernel_pca.py::test_kernel_pca_raise_not_fitted_error'
____________________ decomposition/tests/test_kernel_pca.py ____________________
[gw44] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw44' crashed while running 'decomposition/tests/test_kernel_pca.py::test_kernel_pca_consistent_transform'
_____________________________ tests/test_common.py _____________________________
[gw62] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw62' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_estimators_fit_returns_self(readonly_memmap=True)]'
_____________________________ tests/test_common.py _____________________________
[gw31] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw31' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_estimators_dtypes]'
_____________________________ tests/test_common.py _____________________________
[gw16] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw16' crashed while running 'tests/test_common.py::test_check_n_features_in_after_fitting[LarsCV()]'
_________________________ utils/tests/test_extmath.py __________________________
[gw41] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw41' crashed while running 'utils/tests/test_extmath.py::test_randomized_eigsh_reconst_low_rank[10-7]'
_____________________________ tests/test_common.py _____________________________
[gw47] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw47' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_estimators_nan_inf]'
_____________________________ tests/test_common.py _____________________________
[gw34] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw34' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_dtype_object]'
_____________________________ tests/test_common.py _____________________________
[gw65] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw65' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_transformer_preserve_dtypes]'
_____________________________ tests/test_common.py _____________________________
[gw54] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw54' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_transformer_general]'
_____________________________ tests/test_common.py _____________________________
[gw0] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw0' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_estimators_pickle]'
_____________________________ tests/test_common.py _____________________________
[gw18] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw18' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_estimator_sparse_data]'
_____________________________ tests/test_common.py _____________________________
[gw45] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw45' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_pipeline_consistency]'
_____________________________ tests/test_common.py _____________________________
[gw49] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw49' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_fit_check_is_fitted]'
_____________________________ tests/test_common.py _____________________________
[gw58] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw58' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_fit_idempotent]'
_____________________________ tests/test_common.py _____________________________
[gw46] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw46' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_fit_score_takes_y]'
_____________________________ tests/test_common.py _____________________________
[gw24] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw24' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_transformer_general(readonly_memmap=True)]'
_____________________________ tests/test_common.py _____________________________
[gw56] linux -- Python 3.9.10 /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/bin/python3.9
worker 'gw56' crashed while running 'tests/test_common.py::test_estimators[KernelPCA()-check_transformer_data_not_an_array]'
```

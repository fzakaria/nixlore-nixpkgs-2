From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shap: fix broken package
Date: Thu, 05 May 2022 17:15:23 +0000
Message-ID: <158984.c1118850200@nixpkgs.nixlore.dev>
In-Reply-To: <158984@nixpkgs.nixlore.dev>
References: <158984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158984#issuecomment-1118850200
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/fmrzzi9h5pb68y89fr6969qd9yvfhsys-python3.9-slicer-0.0.7.drv' failed with exit code 1;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > slicer/test_slicer.py::test_slicer_ragged_numpy
       >   /build/slicer-0.0.7/slicer/test_slicer.py:26: VisibleDeprecationWarning: Creating an ndarray from ragged nested sequences (which is a list-or-tuple of lists-or-tuples-or ndarrays with different lengths or shapes) is deprecated. If you meant to do this, you must specify 'dtype=object' when creating the ndarray.
       >     values = np.array([
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED slicer/test_slicer.py::test_slicer_sparse - IndexError: too many indic...
       > FAILED slicer/test_slicer.py::test_operations_2d - IndexError: too many indic...
       > =================== 2 failed, 19 passed, 1 warning in 2.36s ====================
       For full logs, run 'nix log /nix/store/fmrzzi9h5pb68y89fr6969qd9yvfhsys-python3.9-slicer-0.0.7.drv'.
error: 1 dependencies of derivation '/nix/store/54wcw7zhf2xzkii0m0qjl84zbfnn2r37-python3.9-shap-0.40.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4kiyfgb763jf8kjc7vwhg8c58vfkijrs-review-shell.drv' failed to build
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/158984
1 package failed to build:
python39Packages.shap

error: build log of '/nix/store/54wcw7zhf2xzkii0m0qjl84zbfnn2r37-python3.9-shap-0.40.0.drv' is not available
error: build log of '/nix/store/884f0c8zdnswz3h65amy8yaf7s7q099y-python3.9-shap-0.40.0' is not available
```

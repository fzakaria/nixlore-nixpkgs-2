From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests fail for `cot` on befc83905c965adfd33e5cae49acb0351f6e0404
Date: Sun, 15 Jan 2023 12:38:08 +0000
Message-ID: <210900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210900
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       last 10 log lines:
       >     warnings.warn("Use set_ide_subtypes() instead", DeprecationWarning)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED COT/commands/tests/test_deploy_esxi.py::TestCOTDeployESXi::test_serial_fixup_stubbed
       > FAILED COT/commands/tests/test_deploy_esxi.py::TestCOTDeployESXi::test_serial_fixup_stubbed_create
       > FAILED COT/commands/tests/test_deploy_esxi.py::TestCOTDeployESXi::test_serial_fixup_stubbed_vm_not_found
       > ERROR COT/commands/tests/test_deploy_esxi.py::TestCOTDeployESXi::test_serial_fixup_stubbed
       > ERROR COT/commands/tests/test_deploy_esxi.py::TestCOTDeployESXi::test_serial_fixup_stubbed_vm_not_found
       > ===== 3 failed, 334 passed, 240 deselected, 3 warnings, 2 errors in 10.20s =====
       For full logs, run 'nix log /nix/store/bnlxv75czhwyv2rmiiwlp5fd53l6ixzy-python3.10-cot-2.2.1.drv'.
```

on latest unstable commit: befc83905c965adfd33e5cae49acb0351f6e0404

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210900

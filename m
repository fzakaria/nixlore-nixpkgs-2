From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.scipy ignores when tests failed
Date: Mon, 31 Jul 2023 23:05:37 +0000
Message-ID: <246453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246453
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Test summary info reports that some tests failed, but the package still built

### Steps To Reproduce
Steps to reproduce the behavior:
`nix build github:yu-re-ka/nixpkgs/b1ec44240c44960791760c86ad9703fbf43d3517#pkgsMusl.python3.pkgs.scipy --impure`

### Expected behavior
The build should fail if tests fail

### Screenshots
```
[...]
python3.10-scipy> =========================== short test summary info ============================                                                                    
python3.10-scipy> FAILED lib/python3.10/site-packages/scipy/spatial/transform/tests/test_rotation.py::test_as_euler_symmetric_axes - AssertionError:                  
python3.10-scipy> = 1 failed, 42000 passed, 2825 skipped, 135 xfailed, 11 xpassed, 4657 warnings in 182.86s (0:03:02) =                                               
python3.10-scipy> /build/source                                                                                                                                       
python3.10-scipy> installCheckPhase completed in 3 minutes 7 seconds                                                                                                  
python3.10-scipy> pythonCatchConflictsPhase                                                                                                                           
python3.10-scipy> pythonRemoveBinBytecodePhase
python3.10-scipy> pythonImportsCheckPhase
python3.10-scipy> Executing pythonImportsCheckPhase
python3.10-scipy> pytestcachePhase
python3.10-scipy> pytestRemoveBytecodePhase
python3.10-scipy> pytestXdistHook

$ 
```

### Additional context
N/A

### Notify maintainers

@doronbehar @fridh

### Metadata
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246453

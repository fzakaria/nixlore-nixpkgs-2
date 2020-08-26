From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos installer tests fail
Date: Wed, 26 Aug 2020 11:32:52 +0000
Message-ID: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/125901359

**To Reproduce**
```
$ nix-build nixos/release-small.nix -A nixos.tests.installer.simple

```
```
machine: output: 
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
error: 
Traceback (most recent call last):
  File "/nix/store/bdfalnsmc6f6i8rm97j0rfk1wwgl6501-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 50, in <module>
  File "/nix/store/bdfalnsmc6f6i8rm97j0rfk1wwgl6501-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
cleaning up
killing machine (pid 6)
(0.00 seconds)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96361

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_5 fails on Hydra x86_64-darwin: 'cc-compiler-darwin_arm64' not declared
Date: Mon, 05 Dec 2022 01:19:11 +0000
Message-ID: <204566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204566
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
https://hydra.nixos.org/job/nixpkgs/trunk/bazel_5.x86_64-darwin

### Build log
```output
ERROR: /private/tmp/nix-build-bazel-5.2.0.drv-0/bazel_src/src/tools/execlog/BUILD:12:12: Target '//src/tools/execlog:parser' depends on toolchain '@local_config_cc//:cc-compiler-darwin_arm64', which cannot be found: no such target '@local_config_cc//:cc-compiler-darwin_arm64': target 'cc-compiler-darwin_arm64' not declared in package '' defined by /private/var/tmp/_bazel__nixbld1/403dbe24cc0b4478e48fc17c13fc4472/external/local_config_cc/BUILD'
ERROR: Analysis of target '//src/tools/execlog:parser_deploy.jar' failed; build aborted: 
INFO: Elapsed time: 21,044s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (40 packages loaded, 150 targets configured)
FAILED: Build did NOT complete successfully (40 packages loaded, 150 targets configured)
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
On Hydra "maximum-snail" machine

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204566

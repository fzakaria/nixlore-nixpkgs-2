From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure building pkgsCross.aarch64-android-prebuilt.bash
Date: Tue, 23 Nov 2021 03:37:55 +0000
Message-ID: <147084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147084
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When cross compiling bash for aarch64-android-prebuilt, the build fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.aarch64-android-prebuilt.bash`
2. Observe error

### Expected behavior
The build should succeed.

### Additional context
Output log: https://paste.rs/mnq

### Notify maintainers

@dtzWill

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-9-amd64, Debian GNU/Linux, 11 (bullseye)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(user): `"nixpkgs-21.11pre333180.98747f27ecf"`
 - channels(root): `"nixpkgs-21.11pre332724.73f81a044cf"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [pkgsCross.aarch64-android-prebuilt.bash]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147084

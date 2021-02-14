From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman 3.0.0 - hash mismatch in fixed-output derivation
Date: Sun, 14 Feb 2021 20:10:53 +0000
Message-ID: <113148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113148
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The hash of the source is different of the specified in the Podman derivation. In derivation it's `sha256-gXevySd4zzByK7ByRK9NOKYc63/5qYwo3F8JHo6IMZA=` but it's actually `sha256-xCvSueNAfP8pYlwu4pKIXtt7hVx8UNh6a0p+uQWPWbc=`.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable podman in configuration.nix
2. switch to the new configuration.
3. Error happens.

**Expected behavior**

Build podman.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
```
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/CONTRIBUTING.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/LICENSE'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/OWNERS'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/README.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/RELEASE.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/SECURITY.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/SECURITY_CONTACTS'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/code-of-conduct.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/go.mod'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/go.sum'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/klog.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/klog/v2/klog_file.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/utils/LICENSE'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/k8s.io/utils/integer/integer.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/modules.txt'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/LICENSE'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/allocator.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/doc.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/fields.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/jsontagutil.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/list.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/listreflect.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/listunstructured.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/map.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/mapreflect.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/mapunstructured.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/reflectcache.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/scalar.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/structreflect.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/value.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/valuereflect.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/structured-merge-diff/v4/value/valueunstructured.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/.gitignore'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/.travis.yml'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/CONTRIBUTING.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/LICENSE'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/OWNERS'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/README.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/RELEASE.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/SECURITY_CONTACTS'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/code-of-conduct.md'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/fields.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/go.mod'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/go.sum'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/yaml.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/vendor/sigs.k8s.io/yaml/yaml_go110.go'
warning: --- Suspicious file --- nix-daemon
skipping suspicious writable file '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv.chroot/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source/version/version.go'
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/l4ryigsjxl13qb216xca7bwq0387ilwd-source.drv':
  specified: sha256-gXevySd4zzByK7ByRK9NOKYc63/5qYwo3F8JHo6IMZA=
     got:    sha256-xCvSueNAfP8pYlwu4pKIXtt7hVx8UNh6a0p+uQWPWbc=
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------- nix
path '/nix/store/nqsbd53jjk9lpiyxxr5wyrsh53k2a59a-source' is not valid
```
**Notify maintainers**

@marsam

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.14, NixOS, 21.05.20210213.ff96a0f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre250162.34ad166a830"`
 - nixpkgs: `/etc/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: podman
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113148

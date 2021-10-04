From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_13.compiler-rt: fails to build on aarch64 with /build/source/compiler-rt/build/lib/fuzzer/libcxx_fuzzer_aarch64/include/c++/v1/__config:1065:41: error: a destructor cannot be 'constexpr'
Date: Mon, 04 Oct 2021 05:31:02 +0000
Message-ID: <140441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140441
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Compile fails on aarch64 master [build log](https://github.com/NixOS/nixpkgs/files/7275684/llvmlog.txt).

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to install ungoogled-chromium on aarch64 master

### Expected behavior
compile

### Notify maintainers

### Metadata
hardly relevant, as this is marked broken in master
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.14.8, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"home-manager, nixos-21.11pre319271.31ffc50c571"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
llvmPackages_13.compiler-rt
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140441

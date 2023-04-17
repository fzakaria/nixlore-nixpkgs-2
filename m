From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve
Date: Mon, 17 Apr 2023 16:29:31 +0000
Message-ID: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
nixos-rebuild switch

### Build log

```
checking for references to /build/ in /nix/store/b0lv2di80qgnfhk7hxppmwz3xial1kny-davinci-resolve-17.4.3...
patching script interpreter paths in /nix/store/b0lv2di80qgnfhk7hxppmwz3xial1kny-davinci-resolve-17.4.3
"gcc" -MMD -MF /build/source/Build/OvmfX64/RELEASE_GCC5/X64/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/OUTPUT/openssl/crypto/buffer/buffer.obj.deps @/build/source/Build/OvmfX64/RELEASE_GCC5/X64/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/OUTPUT/cc_resp.txt -c -o /build/source/Build/OvmfX64/RELEASE_GCC5/X64/CryptoPkg/Library/OpensslLib/OpensslLibCrypto/OUTPUT/openssl/crypto/buffer/buffer.obj  /build/source/CryptoPkg/Library/OpensslLib/openssl/crypto/buffer/buffer.c
"gcc" -MMD -MF /build/source/Build/OvmfX64/RELEASE_GCC5/X64/NetworkPkg/HttpBootDxe/HttpBootDxe/OUTPUT/AutoGen.obj.deps -g -Os -fshort-wchar -fno-builtin -fno-strict-aliasing -Wall -Werror -Wno-array-bounds -include AutoGen.h -fno-common -ffunction-sections -fdata-sections -DSTRING_ARRAY_NAME=HttpBootDxeStrings -m64 -fno-stack-protector "-DEFIAPI=__attribute__((ms_abi))" -maccumulate-outgoing-args -mno-red-zone -Wno-address -mcmodel=small -fpie -fno-asynchronous-unwind-tables -Wno-address -flto -DUSING_LTO -Os -Wno-unused-but-set-variable -Wno-unused-const-variable -DMDEPKG_NDEBUG -mno-mmx -mno-sse -D DISABLE_NEW_DEPRECATED_INTERFACES -D TDX_GUEST_SUPPORTED -D SECURE_BOOT_FEATURE_ENABLED -D ENABLE_MD5_DEPRECATED_INTERFACES -c -o /build/source/Build/OvmfX64/RELEASE_GCC5/X64/NetworkPkg/HttpBootDxe/HttpBootDxe/OUTPUT/./AutoGen.obj -I/build/source/NetworkPkg/HttpBootDxe -I/build/source/Build/OvmfX64/RELEASE_GCC5/X64/NetworkPkg/HttpBootDxe/HttpBootDxe/DEBUG -I/build/source/MdePkg -I/build/source/MdePkg/Include -I/build/source/MdePkg/Test/UnitTest/Include -I/build/source/MdePkg/Include/X64 -I/build/source/MdeModulePkg -I/build/source/MdeModulePkg/Include -I/build/source/NetworkPkg -I/build/source/NetworkPkg/Include /build/source/Build/OvmfX64/RELEASE_GCC5/X64/NetworkPkg/HttpBootDxe/HttpBootDxe/DEBUG/AutoGen.c
shrinking /nix/store/2d3bnm1kqpabf83sprldfpl78my8r3k8-wpsoffice-11.1.0.11691/opt/kingsoft/wps-office/office6/wpsoffice
ln: failed to create symbolic link '/nix/store/b0lv2di80qgnfhk7hxppmwz3xial1kny-davinci-resolve-17.4.3/libs/libcrypt.so.1': No such file or directory
/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/m0ww1p70xmkf5nbd5pl15pla96z143ic-davinci-resolve-17.4.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/dl3aqi8jyp4dl1r01vl14q3rfg99w2dx-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nhn6q746ihdzvhbavvhr5yji6wlc52dq-davinci-resolve-init.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-python-2.7.18.6.drv-1': Directory not empty
error: 1 dependencies of derivation '/nix/store/bk5174z66xhg7qki70n1zkvj82kjz199-davinci-resolve-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9670b9sq1w556rbjf6wdlwjdxzjh0bfn-davinci-resolve.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aqmayawlfrmc3b6lfb3dp9dfjiginblj-system-path.drv' failed to build

```

### Additional context

Havn't updated this computer in a couple of weeks and now Davinci won't let me update NixOS as it fails the build

### Notify maintainers

@jshcmpbll 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22, NixOS, 23.05 (Stoat), 23.05pre470969.0e19daa510e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226671

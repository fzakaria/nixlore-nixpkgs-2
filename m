From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangd: binary not present
Date: Thu, 01 Jul 2021 18:42:55 +0000
Message-ID: <128909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128909
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
```
/nix/store/sjvafn1hkr1cksby9dalrvmli6ymdb1z-clang-tools-12.0.0/bin/clangd: line 27: /nix/store/scx436nnh1nrfkwk7fla0rhf1ax5ys4k-clang-12.0.0/bin/clangd: No such file or directory
```
and
```
ls /nix/store/scx436nnh1nrfkwk7fla0rhf1ax5ys4k-clang-12.0.0/bin/
clang    clang-12     clang-cl   clang-extdef-mapping  clang-offload-bundler  clang-refactor  clang-scan-deps  diagtool  scan-build
clang++  clang-check  clang-cpp  clang-format          clang-offload-wrapper  clang-rename    cpp              hmaptool
```
**To Reproduce**
 1. `nix-shell -p clang-tools`
 2. `clangd`

**Expected behavior**
Clangd should launch.

**Notify maintainers**
@aherrmann

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9-zen1, NixOS, 21.11pre299299.3a8d7958a61 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre299299.3a8d7958a61, nixos-stable-20.03.3328.6d1a044fc9f, nixos-unstable"`
 - channels(hiro): `"nixos-21.11pre299299.3a8d7958a61"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128909

From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia fails to build on macos
Date: Mon, 01 Mar 2021 17:08:28 +0000
Message-ID: <114766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114766
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nix-build '<nixpkgs>' -A julia`

produces
```
ld: library not found for -lgfortblas
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
**Notify maintainers**

@garrison

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/6z3a76k322cwr63ndr6cni2csai5rcf6-DarwinTools-1
  /nix/store/wyjlk6rwj2krarb1i3yrn59h11k1vmmb-nix-info
copying path '/nix/store/6z3a76k322cwr63ndr6cni2csai5rcf6-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/wyjlk6rwj2krarb1i3yrn59h11k1vmmb-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dom): `"nixpkgs-21.05pre272788.870dbb751f4"`
 - nixpkgs: `/Users/dom/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114766

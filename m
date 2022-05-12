From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joshuto: build broken on darwin x86_64
Date: Thu, 12 May 2022 10:49:21 +0000
Message-ID: <172685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172685
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-env -iA nixpkgs.joshuto` on darwin x86_64

### Build log

Build log on darwin x86_64
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0iw38yw0md7cjsmrsgqaglym9j4hf61l-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/7bi4gmvirw8amkxc7aclligj7gs2jymp-joshuto-0.9.3-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-joshuto-0.9.3.drv-0/source//Cargo.lock and /private/tmp/nix-build-joshuto-0.9.3.drv-0/joshuto-0.9.3-vendor.tar.gz/Carg>
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/9algqp49ny3ghkyvsnysh1k42ksac55p-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/9algqp49ny3ghkyvsnysh1k42ksac55p-cl>
   Compiling libc v0.2.119
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.36
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.86
   Compiling version_check v0.9.4
   Compiling memchr v2.4.1
   Compiling autocfg v1.1.0
   Compiling bitflags v1.3.2
   Compiling log v0.4.14
   Compiling ppv-lite86 v0.2.16
   Compiling unicode-width v0.1.9
   Compiling proc-macro-hack v0.5.19
   Compiling siphasher v0.3.9
   Compiling crossbeam-utils v0.8.7
   Compiling lazy_static v1.4.0
   Compiling nix v0.13.1
   Compiling serde v1.0.136
   Compiling unicode-segmentation v1.9.0
   Compiling strsim v0.8.0
   Compiling signal-hook v0.3.13
   Compiling same-file v1.0.6
   Compiling cfg-if v0.1.10
   Compiling vec_map v0.8.2
   Compiling serde_derive v1.0.136
   Compiling regex-syntax v0.6.25
   Compiling numtoa v0.1.0
   Compiling void v1.0.2
   Compiling ansi_term v0.12.1
   Compiling cassowary v0.3.0
   Compiling utf8parse v0.1.1
   Compiling fnv v1.0.7
   Compiling pathdiff v0.2.1
   Compiling alphanumeric-sort v1.4.4
   Compiling whoami v0.9.0
   Compiling colors-transform v0.2.11
   Compiling shell-words v1.1.0
   Compiling trash v1.3.0
   Compiling textwrap v0.11.0
   Compiling phf_shared v0.10.0
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling num-traits v0.2.14
   Compiling num-integer v0.1.44
   Compiling walkdir v2.3.2
   Compiling open v2.1.1
   Compiling heck v0.3.3
   Compiling crossbeam-channel v0.5.2
   Compiling aho-corasick v0.7.18
   Compiling bstr v0.2.17
   Compiling getrandom v0.2.5
   Compiling atty v0.2.14
   Compiling dirs-sys-next v0.1.2
   Compiling dirs-sys v0.3.6
   Compiling time v0.1.43
   Compiling fsevent-sys v4.1.0
   Compiling filetime v0.2.15
   Compiling dirs v1.0.5
   Compiling signal-hook-registry v1.4.0
   Compiling termion v1.5.6
   Compiling users v0.11.0
   Compiling quote v1.0.15
   Compiling rand_core v0.6.3
   Compiling clap v2.34.0
   Compiling dirs-next v2.0.0
   Compiling dirs v4.0.0
   Compiling notify v5.0.0-pre.13
   Compiling regex v1.5.4
   Compiling tui v0.17.0
   Compiling rand_chacha v0.3.1
   Compiling shellexpand v2.1.0
   Compiling xdg v2.4.1
   Compiling rand v0.8.5
   Compiling globset v0.4.8
   Compiling rustyline v4.1.0
   Compiling toml v0.5.8
   Compiling chrono v0.4.19
   Compiling phf_generator v0.10.0
   Compiling phf_macros v0.10.0
   Compiling structopt-derive v0.4.18
   Compiling phf v0.10.1
   Compiling structopt v0.3.26
   Compiling joshuto v0.9.3 (/private/tmp/nix-build-joshuto-0.9.3.drv-0/source)
error: linking with `/nix/store/9algqp49ny3ghkyvsnysh1k42ksac55p-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
  |
  = note: "/nix/store/9algqp49ny3ghkyvsnysh1k42ksac55p-clang-wrapper-11.1.0/bin/cc" "-m64" "-arch" "x86_64" "/private/tmp/nix-build-joshuto-0.9.3.drv-0/source/target/x86_64>
  = note: ld: framework not found CoreServices
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `joshuto` due to previous error
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@figsoda
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(matthias.thym): `"darwin, home-manager, nixpkgs, unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172685

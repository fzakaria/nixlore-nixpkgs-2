From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vector
Date: Sun, 23 Apr 2023 23:52:46 +0000
Message-ID: <227896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227896
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *vector*

### Build log
```
error: internal compiler error: no errors encountered even though `delay_span_bug` issued                                                                         error: internal compiler error: broken MIR in Item(WithOptConstParam { did: DefId(0:2573 ~ vector_buffers[61ee]::variants::disk_v2::record::_::{impl#0}::resolve), const_param_did: None }) (after phase change to runtime-optimized) at bb4[53]:                                                             Field projection `(*_4).field[3]` specified type `rkyv::boxed::ArchivedBox<[u8]>`, but actual type is `<rkyv::with::With<rkyv::with::With<&[u8], rkyv::with::RefAsBox>, rkyv::with::CopyOptimize> as rkyv::Archive>::Archived`                  --> lib/vector-buffers/src/variants/disk_v2/record.rs:46:10
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@happysalada @thoughtpolice

### Metadata

- system: `"x86_64-linux"`                            - host os: `Linux 6.2.11-zen1, NixOS, 23.05 (Stoat), 23.05.20230419.645bc49`                                - multi-user?: `no`                                   - sandbox: `yes`                                      - version: `nix-env (Nix) 2.13.3`                     - channels(root): `"nixos, nixos-22.11-small-22.11-small"`                                                  - nixpkgs: `not found`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227896

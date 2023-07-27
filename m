From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intermittent build failure: json5 timing test
Date: Thu, 27 Jul 2023 04:21:06 +0000
Message-ID: <245656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245656
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build --attr python3Packages.json5 --check`

### Build log

https://gist.github.com/l0b0/7eb402a75380b6415f904b92d0f7de6e

### Additional context

I don't have the time to test against other Python versions. Presumably it should be enough to skip `tests/lib_test.py::TestDumps::test_object_roundtrip` and any other tests using `hypothesis.errors.Flaky`.

### Notify maintainers

@veehaitch 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.2274.6dc93f0daec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245656

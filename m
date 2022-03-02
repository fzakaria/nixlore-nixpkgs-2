From: "mkhl" <mkhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix flake check` fails for yarn packages
Date: Wed, 02 Mar 2022 20:26:38 +0000
Message-ID: <162528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162528
X-GitHub-Login: mkhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix flake check` fails for yarn packages

### Steps To Reproduce
Steps to reproduce the behavior:
1. git clone https://github.com/mkhl/yarn-flake-check
2. cd yarn-flake-check
3. nix flake check

### Expected behavior
the checks succeed

### Screenshots
```console
error: a 'aarch64-linux' with features {} is required to build '/nix/store/ayfxz488paiyyaiz6sbgcdvv5r063g1a-yarn.nix.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```
### Additional context
none

### Notify maintainers

maybe @jtojnar?

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11-200.fc35.x86_64, Fedora Linux, 35 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(mkhl): `"nixpkgs"`
 - nixpkgs: `/home/mkhl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162528

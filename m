From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cargo-watch` build failure on aarch64-darwin
Date: Wed, 17 Nov 2021 06:29:39 +0000
Message-ID: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `cargo-watch` package fails to build on aarch64-darwin. This appears to be related to a failure running the build script for the crate [mac-notification-sys](https://github.com/h4llow3En/mac-notification-sys).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try building `cargo-watch` on aarch64-darwin.
2. Observe failure.

### Expected behavior
The package to build.

### Screenshots
n/a

### Additional context
See https://gist.github.com/samuela/64da4e242830cd92054121030828a691 for the complete build log.

### Notify maintainers

@xrelkd @ivan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cargo-watch
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146349

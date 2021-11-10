From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extension-rust-analyzer fails to extract
Date: Wed, 10 Nov 2021 01:26:53 +0000
Message-ID: <145298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145298
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error while installing vscode-extensions.matklad.rust-analyzer

### Steps To Reproduce
```sh
$ nix-env -iA nixos.vscode-extensions.matklad.rust-analyzer
installing 'vscode-extension-rust-analyzer-0.2.751'
these derivations will be built:
  /nix/store/jvj1vmdj5d6ap9nky87x5ciq4qz8sq2k-vscode-extension-rust-analyzer-0.2.751.drv
building '/nix/store/jvj1vmdj5d6ap9nky87x5ciq4qz8sq2k-vscode-extension-rust-analyzer-0.2.751.drv'...
unpacking sources
unpacking source archive /nix/store/5c44wm9c3pafx9ir9hmniwrc66pi5mdx-rust-analyzer-0.2.751-vsix/rust-analyzer.zip
unzip:  cannot find or open /nix/store/5c44wm9c3pafx9ir9hmniwrc66pi5mdx-rust-analyzer-0.2.751-vsix/rust-analyzer.zip, /nix/store/5c44wm9c3pafx9ir9hmniwrc66pi5mdx-rust-analyzer-0.2.751-vsix/rust-analyzer.zip.zip or /nix/store/5c44wm9c3pafx9ir9hmniwrc66pi5mdx-rust-analyzer-0.2.751-vsix/rust-analyzer.zip.ZIP.
do not know how to unpack source archive /nix/store/5c44wm9c3pafx9ir9hmniwrc66pi5mdx-rust-analyzer-0.2.751-vsix/rust-analyzer.zip
builder for '/nix/store/jvj1vmdj5d6ap9nky87x5ciq4qz8sq2k-vscode-extension-rust-analyzer-0.2.751.drv' failed with exit code 1
error: build of '/nix/store/jvj1vmdj5d6ap9nky87x5ciq4qz8sq2k-vscode-extension-rust-analyzer-0.2.751.drv' failed
```

### Expected behavior
No failure

### Notify maintainers
@oxalica

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre326932.b165ce0c4ef"`
 - channels(spencer): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - vscode-extensions.matklad.rust-analyzer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145298

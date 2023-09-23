From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to install inetutils on Darwin
Date: Sat, 23 Sep 2023 08:51:09 +0000
Message-ID: <256851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256851
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As mentioned in the title.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env --install -A nixpkgs.inetutils

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots

```
installing 'inetutils-2.4'
error: this derivation has bad 'meta.outputsToInstall'
```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aaron): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/aaron/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256851

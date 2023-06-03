From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: `darwin.builder` does not belong to the `Builder` part
Date: Sat, 03 Jun 2023 23:31:37 +0000
Message-ID: <235858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235858
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`darwin.builder` sets up a **remote builder**. According to the documentation, it is not a [Nix function](https://nixos.org/manual/nix/stable/language/constructs.html#functions) that produce a [derivation](https://nixos.org/manual/nix/stable/language/derivations.html), and its documentation should not be put under that part.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Visit https://nixos.org/manual/nixpkgs/stable/#sec-darwin-builder

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.186-g3813583ccf55`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/store/k916pxv4jfsxcyjjc86ah552qjy5jwvb-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235858

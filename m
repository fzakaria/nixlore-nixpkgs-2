From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install extensions on Vieb
Date: Sun, 08 Aug 2021 02:29:00 +0000
Message-ID: <133077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133077
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Vieb web browser is supposed to have ([limited](https://github.com/Jelmerro/Vieb/issues/130)) support for installing Chrome extensions (such as Dark Reader). When I try to do this, it gives me an `ENOENT` error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Vieb via nixpkgs.
2. `vieb 'https://chrome.google.com/webstore/detail/dark-reader/eimadpbcbfnmbkopoojfekhnkhdbieeh'` to open Dark Reader extension.
3. Type `:extensions install` to try to install extension.

This leads to an `ENOENT` error.

### Expected behavior
It should install the extension.

### Notify maintainers
@gebner @fortuneteller2k 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1669.973910f5c31 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.05.1669.973910f5c31, nixpkgs-unstable-21.11pre304227.ecaf3da9340"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133077

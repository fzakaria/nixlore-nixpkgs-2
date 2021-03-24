From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vscode fails to install
Date: Wed, 24 Mar 2021 12:03:00 +0000
Message-ID: <117463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117463
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Vscode fails to install because `vscode-update.azurewebsites.net` no longer exists.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p vscode`

**Expected behavior**
Vscode gets downloaded

**Notify maintainers**
@Synthetica9 @eadwu 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 20.09.3398.f26c6ddc472 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(minibill): `"home-manager-20.09, unstable-21.05pre277486.f5e8bdd07d1"`
 - channels(root): `"nixos-20.09.3554.f8929dce13e, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117463

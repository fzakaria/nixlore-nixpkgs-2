From: "e-minguez" <e-minguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubeswitch pkg missing the script that makes it work
Date: Thu, 15 Jun 2023 09:12:32 +0000
Message-ID: <237886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237886
X-GitHub-Login: e-minguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Kubeswitch requires both the binary and a script https://github.com/danielfoehrKn/kubeswitch/blob/master/docs/installation.md#switch-command

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kubeswitch
2. Try to use `switch`

### Expected behavior
Kubeconfig is set as intended

### Screenshots

### Additional context
https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/tools/kubeswitch/default.nix only adds the binary, not the script itself.

On the other hand, I'm not using nix directly but via fleek.

### Notify maintainers
@bryanasdev000

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/fqjg9y9pwh9cg2izs76kkv0wwwpsqp1v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237886

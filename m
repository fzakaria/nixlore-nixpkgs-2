From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teck-programmer broken in master
Date: Fri, 22 Oct 2021 12:28:39 +0000
Message-ID: <142564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142564
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
teck-programmer fails at installPhase with
```
node-gyp-build: command not found
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#teck-programmer`
2. ...
3. ...

### Expected behavior
Should build

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional contexts
confirmed on hydra on all 3 architectures

I will do a bisect asap

### Notify maintainers
@lourkeur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - nixpkgs: `/nix/store/p53cz6rh27q40g9i0q98k3vfrz6lm12w-source`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142564

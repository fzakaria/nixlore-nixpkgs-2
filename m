From: "mh182" <mh182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing package - attribute 'jless' in selection path 'nixos.jless' not found
Date: Wed, 02 Mar 2022 13:55:14 +0000
Message-ID: <162489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162489
X-GitHub-Login: mh182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to install `jless` as described on the [NixOS Search Packages](https://search.nixos.org/packages?channel=21.11&show=jless&from=0&size=50&sort=relevance&type=packages&query=jless) I get an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy installation command from the NixOS package search to install `jless` (see link above)
2. Paste the command into the command shell 
```
❯ nix-env -iA nixos.jless
error: attribute 'jless' in selection path 'nixos.jless' not found
```

### Expected behavior
`jless` is installed.

### Notify maintainers
@jfchevrette

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336020.2128d0aa28e"`
 - channels(max): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162489

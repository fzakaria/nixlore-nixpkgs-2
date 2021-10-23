From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feh: Manpage unavailable
Date: Sat, 23 Oct 2021 15:38:13 +0000
Message-ID: <142671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142671
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The derivation `feh` doesn't include the relevant manpage, while the application itself refers to the manpage as the only source of documentation.

### Steps To Reproduce

```console
$ nix-shell -p feh
$ feh --help
See 'man feh'

$ man feh
No manual entry for feh
```

### Expected behavior

The manpage ought to be available.

### Notify maintainers

@viric @willibutz @globin @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.69, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(nicoo): `"home-manager"`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - feh
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142671

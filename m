From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option --help doesn't seem to work
Date: Wed, 10 Mar 2021 21:32:22 +0000
Message-ID: <115836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115836
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Right now if you run `nixos-option --help` all you get is:

```
No manual entry for nixos-option
```

... but `man nixos-option` does work!  I'm not sure what the problem is.

**To Reproduce**
Steps to reproduce the behavior:
1. `nixos-option --help`

**Expected behavior**
It shows the manpage for nixos-option, OR it prints typical gnu-style --help output.

**Additional context**
- link to [the manpage source](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/man-nixos-option.xml)
- link to [where the cmdline args are defined](https://github.com/NixOS/nixpkgs/blob/7de94ba17706f4546045d6136ea258fde6057e03/nixos/modules/installer/tools/nixos-option/nixos-option.cc#L597-L616)

**Notify maintainers**
@chkno 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 21.05pre274021.d496205cf22 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(bstaffin): `""`
 - channels(root): `"home-manager, nixos-21.05pre274021.d496205cf22, nixpkgs-20.09.3346.4d0ee90c6e2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115836

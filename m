From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Man page for iostat broken
Date: Thu, 19 Aug 2021 14:07:41 +0000
Message-ID: <134805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134805
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`man iostat` produces the following error:

```
/run/current-system/sw/bin/man: warning: /run/current-system/sw/share/man/man1/iostat.1.xz.gz: ignoring bogus filename
No manual entry for iostat
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the sysstat package (dil56c6nfhzwcy8jk9ckq08fxrkmxady-sysstat-12.4.3)
2. `man iostat`
3. Observe the error

### Expected behavior
The manual page for iostat(1)

### Notify maintainers
@edolstra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1176.0b8b127125e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1176.0b8b127125e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  sysstat
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134805

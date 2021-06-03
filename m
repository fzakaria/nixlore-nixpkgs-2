From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub-install: locale directory doesn't exist
Date: Thu, 03 Jun 2021 12:00:13 +0000
Message-ID: <125491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125491
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to 21.05, when running `nixos-rebuild switch --upgrade`, I get the following warning:

```
/nix/store/475gqf8jmkgsnzqr3zspvwj20xdbl0xr-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/475gqf8jmkgsnzqr3zspvwj20xdbl0xr-grub-2.06-rc1/share/locale': No such file or directory.
```

Everything else seems to work fine, but it's unclear what has gone wrong here, or if I should be worried.


**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 21.05.650.eaba7870ffc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05.650.eaba7870ffc"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/125491

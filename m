From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powertop refers to /usr/bin/hcitool
Date: Sat, 03 Oct 2020 16:56:17 +0000
Message-ID: <99492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99492
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

powertop executes hcitool in an FHS location:

```
-+= 00001 root systemd
 \-+= 05340 root /nix/store/dbvllqd3xgqj760l0fb3bl1zhqdyybqw-powertop-2.13/bin/powertop --auto-tune
   \-+- 05443 root /nix/store/pg8f3cm78yyvmhqhvsnaai0jwk922xwg-oil-0.8.1/bin/osh /bin/sh -c /usr/bin/hcitool con 2> /dev/null
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta538.0cfe5377e89 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'experimental-features'
 - version: `nix-env (Nix) 2.3.7`
warning: unknown setting 'experimental-features'
 - channels(root): `"nixos-20.09beta538.0cfe5377e89"`
warning: unknown setting 'experimental-features'
 - channels(grahamc): `"latest"`
warning: unknown setting 'experimental-features'
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99492

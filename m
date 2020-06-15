From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open-vm-tools fails to install due to missing gdk-pixbuf-xlib-2.0
Date: Mon, 15 Jun 2020 23:05:57 +0000
Message-ID: <90544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90544
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Open-vm-tools fails to install:

```
checking for gdk-pixbuf-xlib-2.0 >= 2.21.0 (via pkg-config)... no
configure: error: gdk-pixbuf-xlib-2.0 not found. Please configure without X11 (using --without-x) or install the gdk-pixbuf-xlib-2.0 devel package.
builder for '/nix/store/aryy4mq9nr08dlvmhb2prm6zpyk2dmzr-open-vm-tools-11.0.5.drv' failed with exit code 1
```

**To Reproduce**
```
virtualisation.vmware.guest.enable = true;
```
in /etc/nixos/configuration.nix

**Notify maintainers**
joamaki 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.44, NixOS, 20.09pre228622.029a5de0839 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(alex): `"home-manager"`
 - channels(root): `"nixos-20.09pre229574.0a146054bdf, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: open-vm-tools
# a list of nixos modules affected by the problem
module: virtualisation.vmware.guest
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90544

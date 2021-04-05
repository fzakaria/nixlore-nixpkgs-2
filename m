From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meld GTK icons missing
Date: Mon, 05 Apr 2021 19:07:44 +0000
Message-ID: <118621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118621
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Meld can't find any GTK icons, and doesn't render text.

**To Reproduce**

Install meld under 20.09. Open two directories under meld (i.e. `meld dir1/ dir2/`)

**Expected behavior**

Useful directory diffs etc.

**Screenshots**

![image](https://user-images.githubusercontent.com/127548/113614001-c4c2c100-9606-11eb-8f09-257f31e41270.png)

**Additional context**

This is installed from most recent 20.09, via home-manager.

The console meld was run from produces error logs like:
```
Traceback (most recent call last):
  File "/nix/store/q1fgpmgk5yvqzyl0llfxk8qc3qrgdb8p-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 76, in do_render
    pixbuf = self._get_pixbuf(self.icon_name, self._icon_size)
  File "/nix/store/q1fgpmgk5yvqzyl0llfxk8qc3qrgdb8p-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 64, in _get_pixbuf
    pixbuf = icon_theme.load_icon(name, size, 0).copy()
gi.repository.GLib.Error: gtk-icon-theme-error-quark: Icon 'folder' not present in theme hicolor (0)
cairo.Error: Context.restore() without matching Context.save()
cairo.Error: Context.restore() without matching Context.save()
cairo.Error: Context.restore() without matching Context.save()
cairo.Error: Context.restore() without matching Context.save()
```

entries are triggered as the mouse moves over the meld window

**Notify maintainers**

@jtojnar @mimame

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09.3124.2118cf551b9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3732.91b77fe6942, nixpkgs-20.09.3732.91b77fe6942"`
 - channels(judson): `"home-manager-20.09, nixpkgs-20.09.3732.91b77fe6942"`
 - nixpkgs: `/home/judson/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118621
